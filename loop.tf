provider "aws" {
  region = "eu-north-1"
}

# resource "aws_instance" "my_instance" {
#   count                  = 3
#   ami                    = "ami-040bf97b1644734d8"
#   instance_type          = "t3.micro"
#   key_name               = "id_rsa"
#   vpc_security_group_ids = [aws_security_group.my_sg.id]
#   tags = {
#     Name = "${var.project}-intsance-${count.index}"
#   }
# }

resource "aws_instance" "my_instance" {
  for_each               = var.ami
  ami                    = each.value.ami_id
  instance_type          = each.value.instance_type
  key_name               = "id_rsa"
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  tags = {
    Name = "${var.project}-intsance-${each.key}"
  }
}

# variable "ami" {
#   default = {
#     ubuntu = "ami-040bf97b1644734d8"
#     redhat = "ami-006d28b60ab55c970"
#     amazon = "ami-0a925b514f77b3e1e"
#   }
# }

variable "ami" {
  default = {
    ubuntu = {
      ami_id        = "ami-040bf97b1644734d8"
      instance_type = "t3.micro"
    }
    redhat = {
      ami_id        = "ami-006d28b60ab55c970"
      instance_type = "c7i-flex.large"
    }
    amazon = {
      ami_id        = "ami-0a925b514f77b3e1e"
      instance_type = "t3.micro"
    }
  }
}

resource "aws_security_group" "my_sg" {
  vpc_id = "vpc-0bfd56ef73650dbec"
  ingress {
    protocol    = "TCP"
    from_port   = "22"
    to_port     = "22"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    protocol    = "-1"
    from_port   = "0"
    to_port     = "0"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

variable "project" {
  default = "CBZ"
}

output "name" {
  value = [
    for name, detail in var.ami : name
  ]
}
