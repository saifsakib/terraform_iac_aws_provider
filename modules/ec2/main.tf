resource "aws_eip" "public" {
  domain = "vpc"

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-frontend-eip"
    Tier = "frontend"
  })
}

resource "aws_eip" "bastion" {
  domain = "vpc"

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-bastion-eip"
    Tier = "bastion"
  })
}

resource "aws_instance" "public" {
    instance_type = var.instance_type
    ami = var.ami_id
    key_name = var.key_name
    subnet_id = var.public_subnet_id
    vpc_security_group_ids = [var.public_security_group_id]
    associate_public_ip_address = false
    root_block_device {
        volume_type           = "gp3"
        volume_size           = 20
        delete_on_termination = true
        encrypted             = true
    }

    tags = merge(var.common_tags, {
        Name = "${var.project_name}-public-ec2"
        Tier = "Public"
    })
}

resource "aws_instance" "bastion" {
    instance_type = var.instance_type
    ami = var.ami_id
    key_name = var.key_name
    subnet_id = var.public_subnet_id
    vpc_security_group_ids = [var.public_security_group_id]
    associate_public_ip_address = false
    root_block_device {
        volume_type           = "gp3"
        volume_size           = 20
        delete_on_termination = true
        encrypted             = true
    }

    tags = merge(var.common_tags, {
        Name = "${var.project_name}-bastion-ec2"
        Tier = "Bastion"
    })
}

resource "aws_instance" "private" {
    instance_type = var.instance_type
    ami = var.ami_id
    key_name = var.key_name
    subnet_id = var.private_subnet_id
    vpc_security_group_ids = [var.private_security_group_id]
    associate_public_ip_address = false
    root_block_device {
        volume_type           = "gp3"
        volume_size           = 20
        delete_on_termination = true
        encrypted             = true
    }

    tags = merge(var.common_tags, {
        Name = "${var.project_name}-private-ec2"
        Tier = "Private"
    })
}

resource "aws_eip_association" "public" {
  instance_id   = aws_instance.public.id
  allocation_id = aws_eip.public.id
  depends_on = [aws_instance.public]
}

resource "aws_eip_association" "bastion" {
  instance_id   = aws_instance.bastion.id
  allocation_id = aws_eip.bastion.id
  depends_on = [aws_instance.bastion]
}