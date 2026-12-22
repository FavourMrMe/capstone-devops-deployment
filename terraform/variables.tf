variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name prefix and Project tag applied to every resource"
  type        = string
  default     = "capstone-counter"
}

variable "instance_type" {
  description = "EC2 instance type (x86_64). t3.micro is small and cheap; t3.small is a safer fallback if builds are slow."
  type        = string
  default     = "t3.micro"
}

variable "repo_url" {
  description = "HTTPS URL of the PUBLIC GitHub repo the instance clones"
  type        = string
  default     = "https://github.com/FavourMrMe/capstone-devops-deployment.git"
}

variable "repo_branch" {
  description = "Branch to clone and deploy"
  type        = string
  default     = "main"
}
