resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    enable_dns_hostnames = true
    enable_dns_support   = true
    tags = merge(var.common_tags,{
        Name = "${var.project_name}-vpc"   
    })
}

resource "aws_internet_gateway" "main" {
    vpc_id = aws_vpc.main.id
    tags = merge(var.common_tags,{
        Name = "${var.project_name}-igw"
        Type = "Public"
    })
}

resource "aws_eip" "nat" {
    count = length(var.private_subnet_cidrs)
    domain = "vpc"
    depends_on = [aws_internet_gateway.main]
    tags = merge(var.common_tags,{
        Name = "${var.project_name}-${count.index+1}-nat-eip"
    })
}

resource "aws_nat_gateway" "main" {
    count = length(var.private_subnet_cidrs)
    allocation_id = aws_eip.nat[count.index].id
    subnet_id = aws_subnet.public[count.index].id
    depends_on = [aws_internet_gateway.main]
    tags = merge(var.common_tags,{
        Name = "${var.project_name}-${count.index+1}-nat-gw"
    })
}

resource "aws_subnet" "public" {
    count = length(var.public_subnet_cidrs)
    vpc_id = aws_vpc.main.id
    map_public_ip_on_launch = true
    cidr_block = var.public_subnet_cidrs[count.index]
    availability_zone = var.availability_zones[count.index]
    tags = merge(var.common_tags,{
        Name = "${var.project_name}-public-subnet-${count.index+1}"
        Type = "Public"
        AZ = var.availability_zones[count.index]
    })
}

resource "aws_subnet" "private" {
    count = length(var.private_subnet_cidrs)
    vpc_id = aws_vpc.main.id
    cidr_block = var.private_subnet_cidrs[count.index]
    availability_zone = var.availability_zones[count.index]
    tags = merge(var.common_tags,{
        Name = "${var.project_name}-private-subnet-${count.index+1}"
        Type = "Private"
        AZ = var.availability_zones[count.index]
    })
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-public-rt"
  })
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id
  count = length(aws_subnet.private)
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main[count.index].id
  }

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-${count.index+1}-private-rt"
  })
}

resource "aws_route_table_association" "public" {
    count = length(aws_subnet.public)
    route_table_id = aws_route_table.public.id
    subnet_id = aws_subnet.public[count.index].id
}

resource "aws_route_table_association" "private" {
    count = length(aws_subnet.private)
    route_table_id = aws_route_table.private[count.index].id
    subnet_id = aws_subnet.private[count.index].id
}