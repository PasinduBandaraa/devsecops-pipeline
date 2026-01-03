terraform {
  backend "s3" {
    bucket         = "terraform-state-pasindubandara-2026"
    key            = "global/s3/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = "us-east-1"
}

# 1. Vulnerability: Open SSH Port
resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Allow SSH"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 2. Vulnerability: Unencrypted Volume
resource "aws_ebs_volume" "data_vol" {
  availability_zone = "us-east-1a"
  size              = 10
  encrypted         = false
}

# 3. Vulnerability: Missing CostCenter Tag (Custom Policy will catch this)
resource "aws_instance" "web" {
  ami           = "ami-0c7217cdde317cfec"
  instance_type = "t2.micro"

  tags = {
    Name = "WebServer"
    # Missing CostCenter tag
  }
}