################################
# PROVIDER AWS
################################
provider "aws" {
  region = "us-east-2"
}

################################
# RECURSO: EC2
################################
resource "aws_instance" "estudo_ec2" {

  ami           = "ami-050352a65e954abb1"
  instance_type = "t3.medium"

  key_name = "Debian"

  subnet_id = "subnet-0df0c7b769f014d2a"

  vpc_security_group_ids = [
    "sg-05ada66945607c35f"
  ]

  tags = {
    Name = "ec2-terraform-estudo"
  }

  lifecycle {
    prevent_destroy = true
  }
}

