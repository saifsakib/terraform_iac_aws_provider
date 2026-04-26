output "public_ec2_id" {
  description = "ID for the Public EC2"
  value = aws_instance.public.id
}

output "bastion_ec2_id" {
  description = "ID for the Bastion EC2 server"
  value = aws_instance.public.id
}

output "private_ec2_id" {
  description = "ID for the Private EC2 server"
  value = aws_instance.private.id
}

output "public_ec2_ip" {
  description = "IP for the Public EC2 server"
  value = aws_eip.public.public_ip
}

output "bastion_ec2_ip" {
  description = "IP for the Bastion EC2 server"
  value = aws_eip.bastion.public_ip
}

output "private_ec2_ip" {
  description = "IP for the Private EC2 server"
  value = aws_instance.private.private_ip
}