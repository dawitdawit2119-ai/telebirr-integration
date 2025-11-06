
variable "aws_region" {
  description = "The AWS region to deploy the resources in."
  type        = string
  default     = "af-south-1"
}

variable "instance_type" {
  description = "The type of EC2 instance to launch."
  type        = string
  default     = "t3.small"
}

variable "key_name" {
  description = "The name of the EC2 Key Pair to allow SSH access."
  type        = string
  default     = "prod-support" 
}

variable "subnet_id" {
  description = "Optional: specific subnet ID to host the Telebirr client. Leave blank to use the default subnet in the first available AZ."
  type        = string
  default     = ""
}


variable "ubuntu_ami_id" {
  description = "Optional: explicit Ubuntu AMI ID to use (bypass SSM lookup)."
  type        = string
  default     = ""
}



variable "project_name" {
  description = "The name of the project."
  type        = string
  default     = "telebirr-client"
}

variable "git_repository_url" {
  description = "The URL of the Git repository to clone."
  type        = string
  default     = "wetruck-ai/telebirr-integration.git"
}

variable "github_app_id_secret_name" {
  description = "The name of the AWS Secret containing the GitHub App ID."
  type        = string
  default     = "github-app-id"
}

variable "github_app_private_key_secret_name" {
  description = "The name of the AWS Secret containing the GitHub App private key."
  type        = string
  default     = "github-app-private-key"
}

variable "telebirr_secrets" {
  description = "The name of the AWS Secret containing the Telebirr credentials."
  type        = string
  default     = "telebirr"
}

variable "ssh_location" {
  description = "The IP addresses to allow SSH access from. For better security, this should be your own IP address."
  type        = list(string)
  default     = ["98.116.237.142/32", "102.218.51.145/32"]
}

variable "domain_name" {
  description = "The domain name for the application."
  type        = string
  default     = "telebirr.wetruck.ai"
}

variable "hosted_zone_id" {
  description = "The ID of the hosted zone for the domain."
  type        = string
  default     = "Z04249823MCX4O1U6GHO9"
}

variable "route53_assume_role_arn" {
  description = "Optional: Cross-account IAM Role ARN in the hosted-zone account that EC2 may assume for DNS-01 automation (sts:AssumeRole). Leave blank to skip."
  type        = string
  default     = "arn:aws:iam::047719638913:role/Assume_ManagedRoute53"
}

variable "cloudwatch_log_stream" {
  description = "CloudWatch Log Stream name for application logs."
  type        = string
  default     = "telebirr-integration"
}

variable "route53_external_id" {
  description = "External ID of the assumed role in main account with Route53 permissions"
  type        = string
  default     = "route53-cross-123"
}
