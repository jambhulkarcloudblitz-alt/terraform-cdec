resource "aws_vpc" "my_vpc" {
  cidr_block = var.cidr_block
  tags = {
    Name = "${var.project}-my-vpc"
    env  = var.env
  }
}

resource "aws_subnet" "pub_subnet" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.pub_cidr
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.project}-public-subnet"
    env  = var.env
  }
}

resource "aws_subnet" "pri_subnet" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = var.pri_cidr
  tags = {
    Name = "${var.project}-private-subnet"
    env  = var.env
  }
}

resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "${var.project}-my-igw"
    env  = var.env
  }
}

resource "aws_default_route_table" "main_rt" {
  default_route_table_id = aws_vpc.my_vpc.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }


  tags = {
    Name = "${var.project}-main-rt"
    env  = var.env
  }
}

resource "aws_instance" "my_instance" {
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  subnet_id              = aws_subnet.pub_subnet.id
  tags = {
    Name = "${var.project}-my-instace"
    env  = var.env
  }
}

resource "aws_security_group" "my_sg" {
  vpc_id = aws_vpc.my_vpc.id
  ingress {
    protocol    = "TCP"
    from_port   = 80
    to_port     = 80
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    protocol    = "TCP"
    from_port   = 22
    to_port     = 22
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}