variable "aws_region" {
  description = "Region for the state bucket and the permissions granted to CI"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name prefix. Must match the Project tag the main stack uses."
  type        = string
  default     = "capstone-counter"
}

variable "github_repo" {
  description = "GitHub repo allowed to assume the CI role, as OWNER/REPO (case-sensitive)"
  type        = string
  default     = "FavourMrMe/capstone-devops-deployment"
}
