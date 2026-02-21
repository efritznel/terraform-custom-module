resource "aws_vpc" "vpc" {
    cidr_block = var.vpc_cidr
    instance_tenancy = var.instance_tenancy

    tags = {
        Name = var.vpc_name
    }
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.vpc.id

    tags = {
        Name = var.igw_name
    }
}

resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.vpc.id
    cidr_block = var.public_subnet_cidr
    map_public_ip_on_launch = var.map_public_ip_on_launch

    tags = {
        Name = var.public_subnet_name
    }
}

resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.vpc.id
    cidr_block = var.private_subnet_cidr
    map_public_ip_on_launch = false

    tags = {
        Name = var.private_subnet_name
    }
}

resource "aws_subnet" "database_subnet" {
    vpc_id = aws_vpc.vpc.id
    cidr_block = var.database_subnet_cidr
    map_public_ip_on_launch = false

    tags = {
        Name = var.database_subnet_name
    }
}

# create public route table
resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.vpc.id      

    tags = {
        Name = var.public_rt_name
    }
}

# Create Route to Internet Gateway in Public Route Table
resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
    gateway_id             = aws_internet_gateway.igw.id    
}

# Associate Public Subnets with Public Route Table
resource "aws_route_table_association" "public_subnet_assoc" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

# Create elastic IP for NAT Gateway
resource "aws_eip" "nat_eip" {
  vpc = true

  tags = {
    Name = "nat-eip"
  }
}

# Create NAT Gateway in Public Subnet 
resource "aws_nat_gateway" "nat_gw" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet.id

  tags = {
    Name = var.nat_gw_name
  }
}

# Create Private Route Table
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = var.private_rt_name
  }
}

# Create Route to NAT Gateway in Private Route Table
resource "aws_route" "private_route" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"
    nat_gateway_id         = aws_nat_gateway.nat_gw.id
}

# Associate Private Subnets with Private Route Table
resource "aws_route_table_association" "private_subnet_assoc" {
  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_rt.id
}

# Associate Database Subnets with Private Route Table
resource "aws_route_table_association" "database_subnet_assoc" {
  subnet_id      = aws_subnet.database_subnet.id
  route_table_id = aws_route_table.private_rt.id
}

/*resource "aws_db_subnet_group" "db_sb_gp" {
  name       = var.database_subnet_group
  subnet_ids = [aws_subnet.database_subnet.id]
  tags = {
    Name = var.database_subnet_group
  }
}*/

