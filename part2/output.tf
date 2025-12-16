output "flask_public_ip" {
  value = aws_instance.flask_ec2.public_ip
}

output "node_public_ip" {
  value = aws_instance.node_ec2.public_ip
}

