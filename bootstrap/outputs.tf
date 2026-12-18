output "state_bucket" {
  description = "Use as -backend-config=bucket=... and as the TF_STATE_BUCKET GitHub variable"
  value       = aws_s3_bucket.state.bucket
}

output "github_actions_role_arn" {
  description = "Use as the AWS_ROLE_ARN GitHub variable"
  value       = aws_iam_role.github_actions.arn
}
