provider "aws" {
  region  = "us-east-1"
  profile = "terraform"
}

resource "aws_instance" "my_instance" {
  ami                    = "ami-0b6d9d3d33ba97d99"
  instance_type          = "c7i-flex.large"
  vpc_security_group_ids = ["sg-00da9a45ed2447552"]
  tags = {
    Name = "my-isntance"
  }
 }


resource "aws_security_group" "my_sg" {
  
}
 

#   tf apply -auto-approve --replace="aws_instance.my_instance" / taint
#   tf import aws_security_group.my_sg sg-00da9a45ed2447552
#   tf apply -auto-approve --refresh-only

