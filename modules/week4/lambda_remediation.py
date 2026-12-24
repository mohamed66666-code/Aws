
import json
import os
import time
import boto3

from botocore.exceptions import ClientError

ec2 = boto3.client("ec2")
ssm = boto3.client("ssm")
events = boto3.client("events")

ISOLATION_SG_ID = os.environ["ISOLATION_SG_ID"]
ISOLATION_SG_MAP = json.loads(os.environ.get("ISOLATION_SG_MAP", "{}"))
FORENSICS_BUCKET = os.environ.get("FORENSICS_BUCKET", "")
PRE_ISOLATION_DOCUMENT = os.environ.get("PRE_ISOLATION_DOCUMENT", "")
IR_TARGET_INSTANCE_IDS = json.loads(os.environ.get("IR_TARGET_INSTANCE_IDS", "[]"))


def extract_instance_id(event):
    detail = event.get("detail", {})

    direct = (
        detail.get("instance_id")
        or detail.get("instanceId")
    )

    if direct:
        return direct

    # Native GuardDuty Finding event shape.
    gd_instance = (
        detail.get("resource", {})
        .get("instanceDetails", {})
        .get("instanceId")
    )
    if gd_instance:
        return gd_instance

    for finding in detail.get("findings", []):
        for resource in finding.get("Resources", []):
            if resource.get("Type") == "AwsEc2Instance":
                resource_id = resource.get("Id", "")
                return resource_id.rsplit("/", 1)[-1]

    return None


def detail_incident_id(event):
    detail = event.get("detail", {})
    return (detail.get("incident_id") or detail.get("id") or
            detail.get("finding", {}).get("Id") or "INC-AUTO-GENERATED")


def collect_pre_isolation_evidence(instance_id, incident_id):
    if not FORENSICS_BUCKET or not PRE_ISOLATION_DOCUMENT:
        return {"status": "skipped", "reason": "Evidence bucket or SSM document not configured"}

    try:
        response = ssm.send_command(
            InstanceIds=[instance_id],
            DocumentName=PRE_ISOLATION_DOCUMENT,
            Parameters={
                "EvidenceBucket": [FORENSICS_BUCKET],
                "IncidentId": [incident_id]
            },
            TimeoutSeconds=60,
            Comment="Pre-isolation forensic evidence collection"
        )
        command_id = response["Command"]["CommandId"]
        deadline = time.time() + 45

        while time.time() < deadline:
            try:
                invocation = ssm.get_command_invocation(
                    CommandId=command_id,
                    InstanceId=instance_id
                )
                status = invocation.get("Status", "Pending")
                if status == "Success":
                    return {"status": "success", "command_id": command_id}
                if status in ("Cancelled", "TimedOut", "Failed", "Cancelling"):
                    return {"status": status.lower(), "command_id": command_id,
                            "details": invocation.get("StatusDetails", "")}
            except ssm.exceptions.InvocationDoesNotExist:
                pass
            time.sleep(3)

        return {"status": "timeout", "command_id": command_id}
    except ClientError as error:
        # Preserve containment even if the target is not currently SSM-managed.
        return {"status": "failed", "reason": str(error)}


def notify_containment_completed(instance_id, incident_id, sg_id, evidence_result):
    """Emit the event that triggers the post-incident report generator."""
    detail = {
        "incident_id": incident_id,
        "scenario": "EC2 containment",
        "affected_resources": [instance_id],
        "containment_actions": [f"Replaced security groups with {sg_id}"],
        "action_results": {"isolation": "success", "evidence_collection": evidence_result},
    }
    try:
        response = events.put_events(Entries=[{
            "Source": "depi.ir.containment",
            "DetailType": "ContainmentCompleted",
            "Detail": json.dumps(detail, default=str),
        }])
        return response.get("FailedEntryCount", 0) == 0
    except ClientError as error:
        # The instance is already isolated; a reporting failure must not undo that.
        print("Failed to emit ContainmentCompleted:", str(error))
        return False


def lambda_handler(event, context):

    print("Incident event:", json.dumps(event, default=str))

    instance_id = extract_instance_id(event)

    if not instance_id:
        return {
            "statusCode": 400,
            "message": "EC2 instance ID missing"
        }

    try:

        # Safety allowlist: automated response is limited to the dedicated IR lab instances.
        if IR_TARGET_INSTANCE_IDS and instance_id not in IR_TARGET_INSTANCE_IDS:
            return {"statusCode": 403, "message": "Instance is not in the approved IR target allowlist"}

        response = ec2.describe_instances(
            InstanceIds=[instance_id]
        )

        instances = [
            instance
            for reservation in response["Reservations"]
            for instance in reservation["Instances"]
        ]

        if not instances:
            return {
                "statusCode": 404,
                "message": "Instance not found"
            }

        instance = instances[0]

        if instance["State"]["Name"] != "running":
            return {
                "statusCode": 409,
                "message": "Instance is not running"
            }

        isolation_sg_id = ISOLATION_SG_MAP.get(instance["VpcId"], ISOLATION_SG_ID)
        isolation_sg = ec2.describe_security_groups(
            GroupIds=[isolation_sg_id]
        )["SecurityGroups"][0]

        if isolation_sg["VpcId"] != instance["VpcId"]:
            return {"statusCode": 400, "message": "No quarantine SG exists in the target instance VPC"}

        incident_id = detail_incident_id(event)
        evidence_result = collect_pre_isolation_evidence(instance_id, incident_id)

        old_groups = [
            group["GroupId"]
            for group in instance.get("SecurityGroups", [])
        ]

        if old_groups == [isolation_sg_id]:

            return {
                "statusCode": 200,
                "instance_id": instance_id,
                "status": "already_isolated"
            }

        ec2.modify_instance_attribute(
            InstanceId=instance_id,
            Groups=[isolation_sg_id]
        )

        print(f"Successfully isolated {instance_id}")

        report_requested = notify_containment_completed(
            instance_id, incident_id, isolation_sg_id, evidence_result
        )

        return {
            "statusCode": 200,
            "instance_id": instance_id,
            "status": "isolated",
            "previous_security_groups": old_groups,
            "evidence_collection": evidence_result,
            "report_requested": report_requested
        }

    except ClientError as error:

        print("AWS Error:", str(error))

        raise