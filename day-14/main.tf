# provider "aws" {
#   region  = "us-east-1"
#   profile = "terraform"
# }

# resource "aws_instance" "my_instance" {
# #   count = 5
#   for_each = toset(var.ami_ids)
#   ami                    = each.value
#   instance_type          = "t3.micro"
#   vpc_security_group_ids = ["sg-00da9a45ed2447552"]
#   tags = {
#     Name = "my-isntance-${each.value}"
#   }
#  }

# variable "ami_ids" {
#   default = ["ami-0b6d9d3d33ba97d99","ami-002192a70217ac181","ami-00adafae70b8029d8"]
# }

# output "public_ip" {
#   value = [for instance in aws_instance.my_instance : instance.public_ip]
# }

# output "arn" {
#   value = [ for instance in aws_instance.my_instance : instance.arn ]
# }


provider "aws" {
  region  = "us-east-1"
  profile = "terraform"
}

resource "aws_instance" "my_instance" {
  count = 5
  ami                    = element(var.ami_ids, count.index)
  instance_type          = "t3.micro"
  vpc_security_group_ids = ["sg-00da9a45ed2447552"]
  tags = {
    Name = "my-isntance-${count.index + 1}"
  }
 }

variable "ami_ids" {
  default = ["ami-0b6d9d3d33ba97d99","ami-002192a70217ac181","ami-00adafae70b8029d8"]
}

output "public_ip" {
  value = [for instance in aws_instance.my_instance : instance.public_ip]
}

output "arn" {
  value = [ for instance in aws_instance.my_instance : instance.arn ]
}
