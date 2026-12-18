output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.app.id
}

output "public_ip" {
  description = "Public IP of the instance"
  value       = aws_instance.app.public_ip
}

output "app_url" {
  description = "URL to open in a browser (give the instance 2-4 minutes to bootstrap)"
  value       = "http://${aws_instance.app.public_ip}"
}
