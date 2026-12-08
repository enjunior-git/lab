resource "aws_vpc" "vpc" {
  tags = {
    Name = "my-custom-vpc"
  }

  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "public1" {
  tags = {
    Name = "subnet-public1"
  }

  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

resource "aws_subnet" "private-1" {
  tags = {
    Name = "subnet-private-1"
  }

  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.2.0/24"
}

resource "aws_subnet" "private-2" {
  tags = {
    Name = "subnet-private-2"
  }

  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.3.0/24"
}

resource "aws_internet_gateway" "igw" {
  tags = {
    Name = "igw"
  }

  vpc_id = aws_vpc.vpc.id
}

resource "aws_route_table" "public" {
  tags = {
    Name = "rtb-public"
  }

  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table" "private" {
  tags = {
    Name = "rtb-private"
  }

  vpc_id = aws_vpc.vpc.id
}

resource "aws_route_table_association" "private" {
  for_each = {
    private-1 = aws_subnet.private-1.id
    private-2 = aws_subnet.private-2.id
  }
  subnet_id = each.value
  route_table_id = aws_route_table.private.id
}
