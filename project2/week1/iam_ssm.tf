data "aws_iam_policy_document" "ec2_ssm_assume" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}
resource "aws_iam_role" "ec2_ssm" {
  name               = "${var.project_name}-${var.environment}-ec2-ssm"
  assume_role_policy = data.aws_iam_policy_document.ec2_ssm_assume.json
  tags               = var.common_tags
}
resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
resource "aws_iam_instance_profile" "ssm" {
  name = "${var.project_name}-${var.environment}-ec2-ssm-profile"
  role = aws_iam_role.ec2_ssm.name
  tags = var.common_tags
}
