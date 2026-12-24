"""Notes API: RBAC by Cognito group, ABAC by record owner, strict input validation."""
import json
import os
import re
import uuid

import boto3

table = boto3.resource("dynamodb").Table(os.environ["TABLE_NAME"])
s3 = boto3.client("s3")
BUCKET = os.environ["DATA_BUCKET"]
TEXT_RE = re.compile(r"^[\w\s.,!?'-]{1,500}$")


def reply(code, body):
    return {
        "statusCode": code,
        "headers": {
            "Content-Type": "application/json",
            "Cache-Control": "no-store",
            "X-Content-Type-Options": "nosniff",
            "Strict-Transport-Security": "max-age=31536000",
        },
        "body": json.dumps(body),
    }


def lambda_handler(event, context):
    claims = (event.get("requestContext", {}).get("authorizer") or {}).get("claims") or {}
    user = claims.get("sub")
    if not user:
        return reply(401, {"error": "unauthenticated"})
    groups = set(filter(None, re.split(r"[,\[\]\s]+", str(claims.get("cognito:groups", "")))))
    if not groups & {"admin", "reader"}:
        return reply(403, {"error": "no role assigned"})

    method = event.get("httpMethod")
    note_id = (event.get("pathParameters") or {}).get("id")

    if method == "GET" and not note_id:
        items = table.query(
            KeyConditionExpression="#o = :o",
            ExpressionAttributeNames={"#o": "owner"},
            ExpressionAttributeValues={":o": user},
        )["Items"]
        return reply(200, {"items": items})

    if method == "POST":
        try:
            text = json.loads(event.get("body") or "")["text"]
        except (ValueError, KeyError, TypeError):
            return reply(400, {"error": "body must be {\"text\": \"...\"}"})
        if not isinstance(text, str) or not TEXT_RE.match(text):
            return reply(400, {"error": "invalid text"})
        item = {"owner": user, "id": str(uuid.uuid4()), "text": text}
        table.put_item(Item=item)
        s3.put_object(Bucket=BUCKET, Key=f"app/{user}/{item['id']}.json", Body=json.dumps(item).encode())
        return reply(201, item)

    if method == "DELETE" and note_id:
        if "admin" not in groups:
            return reply(403, {"error": "admin role required"})
        # The key includes the caller, so nobody can delete another owner's record.
        table.delete_item(Key={"owner": user, "id": note_id})
        return reply(200, {"deleted": note_id})

    return reply(405, {"error": "method not allowed"})
