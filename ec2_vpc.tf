/*  provider "aws" {
   region = "us-east-1"
}


resource "aws_key_pair" "key" {
   key_name = "terra-key"
   public_key = file("/home/ubuntu/.ssh/terra-key.pub")
}

resource "aws_default_vpc" "default_vpc" {

}

resource "aws_security_group" "allow_ssh" {

   name = "allow_ssh"
   description = "allow ssh inbound rule"
   vpc_id = aws_default_vpc.default_vpc.id
   ingress {
      description = "TLS from VPC"
      from_port = 22
      to_port = 22
      protocol = "TCP"
      cidr_blocks = ["0.0.0.0/0"]
   }


   tags = {
     name = "allo_ssh"
  }
}


resource "aws_instance" "my-ec2" {
   key_name = aws_key_pair.key.key_name
   ami = var.ec2_ubuntu_ami
   instance_type = "t3.micro"
   vpc_security_group_ids = [aws_security_group.allow_ssh.id]

   tags = {
     Name = "my-Ec2"
  }
} */

provider "aws" {
   region = "us-east-1"
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

resource "aws_key_pair" "terra_key" {
  key_name   = "terra-key"
  public_key = file("/home/ubuntu/.ssh/terra-key.pub")
}

resource "aws_instance" "my_ec2" {
  ami                         = var.ec2_ubuntu_ami
  instance_type               = "t2.medium"
  key_name                    = aws_key_pair.terra_key.key_name

  subnet_id                   = data.aws_subnets.default.ids[0]
  vpc_security_group_ids      = [aws_security_group.allow_ssh.id]
  associate_public_ip_address = true

  tags = {
    Name = "my-EC2"
  }
}



