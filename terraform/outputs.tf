output "app_instance_id" {
  value = aws_instance.app.id
}

output "app_public_ip" {
  value = aws_instance.app.public_ip
}

output "app_private_ip" {
  value = aws_instance.app.private_ip
}

output "monitor_instance_id" {
  value = aws_instance.monitor.id
}

output "monitor_public_ip" {
  value = aws_instance.monitor.public_ip
}

output "monitor_private_ip" {
  value = aws_instance.monitor.private_ip
}
