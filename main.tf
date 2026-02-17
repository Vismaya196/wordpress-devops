provider "aws" {
  region = "ap-south-1"
}

resource "aws_key_pair" "deployer" {
  key_name   = "wordpress-key"
  public_key = file("my-aws-key.pub")
}

resource "aws_instance" "wordpress_server" {
  ami           = "ami-0f5ee92e2d63afc18" # Ubuntu 22.04 (Check latest)
  instance_type = "t3.micro"
  key_name      = aws_key_pair.deployer.key_name

  security_groups = ["default"]

  tags = {
    Name = "WordPress-Server"
  }
}

