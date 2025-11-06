provider "aws" {
  region = var.aws_region
}

provider "aws" {
  alias  = "route53"
  region = var.aws_region

  assume_role {
    role_arn     = var.route53_assume_role_arn
    session_name = "${var.project_name}-route53"
    external_id  = var.route53_external_id != "" ? var.route53_external_id : null
  }
}

data "aws_ssm_parameter" "ubuntu_ami" {
  count = var.ubuntu_ami_id == "" ? 1 : 0
  name  = "/aws/service/canonical/ubuntu/server/22.04/stable/current/amd64/hvm/ebs-gp2/ami-id"
}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_subnet" "default" {
  filter {
    name   = "default-for-az"
    values = ["true"]
  }

  filter {
    name   = "availability-zone"
    values = [data.aws_availability_zones.available.names[0]]
  }
}

locals {
  selected_subnet_id = var.subnet_id != "" ? var.subnet_id : data.aws_subnet.default.id
}

resource "aws_security_group" "telebirr_client_sg" {
  name        = "${var.project_name}-sg"
  description = "Security group for the Telebirr client EC2 instance."

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.ssh_location
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = concat(var.ssh_location, ["196.188.120.3/32"])
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = concat(var.ssh_location, ["196.188.120.3/32"])
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_cloudwatch_log_group" "telebirr_client_lg" {
  name = "${var.project_name}-lg"
}

resource "aws_iam_role" "telebirr_client_role" {
  name = "${var.project_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "secrets_manager_policy" {
  name        = "${var.project_name}-secrets-manager-policy"
  description = "Policy to allow access to specific Secrets Manager secrets"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = "secretsmanager:GetSecretValue",
        Effect   = "Allow",
        Resource = [
          "arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:${var.telebirr_secrets}-*",
          "arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:${var.github_app_id_secret_name}-*",
          "arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:${var.github_app_private_key_secret_name}-*"
        ]
      }
    ]
  })
}

data "aws_caller_identity" "current" {}

resource "aws_iam_role_policy_attachment" "secrets_manager_attachment" {
  role       = aws_iam_role.telebirr_client_role.name
  policy_arn = aws_iam_policy.secrets_manager_policy.arn
}

resource "aws_iam_role_policy" "telebirr_client_policy" {
  name = "${var.project_name}-policy"
  role = aws_iam_role.telebirr_client_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogStreams"
        ]
        Effect   = "Allow"
        Resource = "${aws_cloudwatch_log_group.telebirr_client_lg.arn}:*"
      }
    ]
  })
}

# Allow EC2 role to assume a cross-account Route53 role (if provided)
resource "aws_iam_policy" "assume_route53_role_policy" {
  name  = "${var.project_name}-assume-route53-role"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = ["sts:AssumeRole"],
        Resource = var.route53_assume_role_arn
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "assume_route53_role_attachment" {
  role       = aws_iam_role.telebirr_client_role.name
  policy_arn = aws_iam_policy.assume_route53_role_policy.arn
}

# (Removed) Route53 DNS-01 IAM policy and attachment – cert issuance handled manually

resource "aws_iam_instance_profile" "telebirr_client_profile" {
  name = "${var.project_name}-profile"
  role = aws_iam_role.telebirr_client_role.name
}

resource "aws_network_interface" "telebirr_client_primary" {
  subnet_id       = local.selected_subnet_id
  security_groups = [aws_security_group.telebirr_client_sg.id]

  tags = {
    Name = "${var.project_name}-eni"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_instance" "telebirr_client" {
  ami           = var.ubuntu_ami_id != "" ? var.ubuntu_ami_id : data.aws_ssm_parameter.ubuntu_ami[0].value
  instance_type = var.instance_type
  key_name      = var.key_name
  iam_instance_profile = aws_iam_instance_profile.telebirr_client_profile.name

  network_interface {
    network_interface_id = aws_network_interface.telebirr_client_primary.id
    device_index         = 0
    delete_on_termination = false
  }

  metadata_options {
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  user_data = templatefile("${path.module}/user-data.sh", {
    git_repository_url = var.git_repository_url,
    telebirr_secrets   = var.telebirr_secrets,
    github_app_id_secret_name = var.github_app_id_secret_name,
    github_app_private_key_secret_name = var.github_app_private_key_secret_name,
    domain_name        = var.domain_name,
    aws_region         = var.aws_region,
    cloudwatch_log_group  = aws_cloudwatch_log_group.telebirr_client_lg.name,
    cloudwatch_log_stream = var.cloudwatch_log_stream,
    hosted_zone_id        = var.hosted_zone_id,
    route53_assume_role_arn = var.route53_assume_role_arn,
    route53_external_id     = var.route53_external_id
  })

  tags = {
    Name = var.project_name
  }
}

resource "aws_eip" "telebirr_client_eip" {
  domain = "vpc"

  tags = {
    Name = "${var.project_name}-eip"
  }
}

resource "aws_eip_association" "telebirr_client_eip_assoc" {
  allocation_id        = aws_eip.telebirr_client_eip.id
  network_interface_id = aws_network_interface.telebirr_client_primary.id
}

resource "aws_route53_record" "telebirr_client_dns" {
  provider = aws.route53

  zone_id = var.hosted_zone_id
  name    = var.domain_name
  type    = "A"
  ttl     = 300
  records = [aws_eip.telebirr_client_eip.public_ip]
}
