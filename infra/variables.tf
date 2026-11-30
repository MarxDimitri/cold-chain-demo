variable "region" {
  description = "AWS region for the bucket. Keep it the same as the Elastic Cloud deployment."
  type        = string
  default     = "eu-central-1"
}

variable "profile" {
  description = "AWS CLI profile (SSO or similar) used by Terraform. Null uses the default credential chain."
  type        = string
  default     = null
}

variable "bucket_prefix" {
  description = "Bucket name prefix; a random suffix is appended because bucket names are global."
  type        = string
  default     = "coldchain"
}

variable "object_lock_days" {
  description = "Default governance-mode retention. Short in the demo so teardown stays possible."
  type        = number
  default     = 7
}

# Resource tags, set as provider default tags. If your AWS organisation enforces a tagging policy, set the values in infra/terraform.tfvars.
variable "project_tag" {
  description = "Owner or project identity used as the project tag."
  type        = string
  default     = "coldchain-demo"
}

variable "team" {
  description = "Team tag."
  type        = string
  default     = "demo-team"
}

variable "org" {
  description = "Organisation tag."
  type        = string
  default     = "demo-org"
}

variable "division" {
  description = "Division tag."
  type        = string
  default     = "demo-division"
}

variable "keep_until" {
  description = "Lease end, YYYY-MM-DD, for policies that delete expired resources. Use 30-90 days for a demo."
  type        = string
  default     = "2027-01-31"
}
