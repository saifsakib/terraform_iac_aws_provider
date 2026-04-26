resource "aws_security_group" "public" {
    vpc_id = var.vpc_id
    description = "security group for public servers doing ssh"
    name = "${var.project_name}-public-sg"
    
    ingress {
        description = "SSH from Server"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = var.ssh_allowed_cidrs
    }

    egress {
        description = "All Outbound"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]
    }

    tags = merge(var.common_tags, {
        Name = "${var.project_name}-public-sg"
        Tier = "Public"
    })
}

resource "aws_security_group" "private" {
    vpc_id = var.vpc_id
    description = "security group for Backend server doing ssh"
    name = "${var.project_name}-backend-sg"
    
    ingress {
        description = "Allowed By only Bastion/Public servers SG"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        security_groups = [aws_security_group.public.id]
    }

    egress {
        description = "All Outbound"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]
    }

    tags = merge(var.common_tags, {
        Name = "${var.project_name}-private-sg"
        Tier = "Private"
    })
}