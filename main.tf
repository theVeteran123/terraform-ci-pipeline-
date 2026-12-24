

resource "aws_instance" "bound_to_fail" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.main.id
  vpc_security_group_ids = [aws_security_group.allow_all_traffic_ipv4.id]

  tags = {
    Name = "Bound_to_Fail"
  }
}

resource "aws_vpc" "main" {
  # For the purpose of this project, I "forgot" the "c" in "block".
  cidr_block = var.vpc_cidr
}

resource "aws_subnet" "main" {
  # For the purpose of this project, the indentation of "vpc_id" is incorrect. 
  vpc_id     = aws_vpc.main.id
  cidr_block = var.subnet_cidr

  tags = {
    Name = "Main"
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main"
  }
}

resource "aws_route_table" "public_endpoint" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.gateway_cidr
    gateway_id = aws_internet_gateway.gw.id
  }
}

resource "aws_route_table_association" "public_endpoint" {
  subnet_id      = aws_subnet.main.id
  route_table_id = aws_route_table.public_endpoint.id
}

# For the purpose of this project, I will allow all traffic. 
resource "aws_security_group" "allow_all_traffic_ipv4" {
  name        = "allow_all"
  description = "Allow all IPv4"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "allow_tls"
  }
}

# For the purpose of this project, I will allow all traffic.
resource "aws_vpc_security_group_ingress_rule" "allow_all_ipv4" {
  security_group_id = aws_security_group.allow_all_traffic_ipv4.id
  cidr_ipv4         = aws_vpc.main.cidr_block
  ip_protocol       = "-1"
}

# For the purpose of this project, the value for "ip_protocol" is incorrect.  
resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_all_traffic_ipv4.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "invalid"
}