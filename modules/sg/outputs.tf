output "public_sg_id" {
  description = "Security group ID for the Public server"
  value = aws_security_group.public.id
}

output "private_sg_id" {
  description = "Security group ID for the Private server"
  value = aws_security_group.private.id
}