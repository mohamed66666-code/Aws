# Optional second IR target deployed inside Project 2 VPC. The original default-VPC
# target is intentionally preserved to avoid replacing existing stateful resources.
resource "aws_security_group" "integrated_ir_target" {
  count       = var.enable_integrated_target ? 1 : 0
  name        = "${var.project_name}-integrated-ir-target-sg"
  description = "SSM-only incident response target in Project 2 VPC; no inbound access"
  vpc_id      = var.integrated_vpc_id

  egress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTPS for SSM and S3 evidence delivery"
  }

  tags = {
    Name      = "${var.project_name}-integrated-ir-target-sg"
    Project   = var.project_name
    ManagedBy = "Terraform"
  }

  lifecycle {
    precondition {
      condition     = var.integrated_vpc_id != null && var.integrated_subnet_id != null
      error_message = "Integrated IR target requires Project 2 VPC and public subnet IDs."
    }
  }
}

resource "aws_instance" "integrated_target" {
  count                       = var.enable_integrated_target ? 1 : 0
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.micro"
  subnet_id                   = var.integrated_subnet_id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.integrated_ir_target[0].id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_ssm_profile.name

  metadata_options {
    http_tokens   = "required"
    http_endpoint = "enabled"
  }

  tags = {
    Name      = "Integrated-Project2-IR-Target-EC2"
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
}

output "integrated_target_instance_id" {
  description = "Optional IR target instance ID in Project 2 VPC. Null unless enabled."
  value       = try(aws_instance.integrated_target[0].id, null)
}

output "integrated_target_security_group_id" {
  description = "Security group for the optional integrated IR target."
  value       = try(aws_security_group.integrated_ir_target[0].id, null)
}
