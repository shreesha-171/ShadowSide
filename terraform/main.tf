terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = " ~> 5.0"
    }
  }
}

variable "aws_region" {
  default = "ap-southeast-2"
}

provider "aws" {
  region = var.aws_region
}

resource "aws_security_group" "shadowside_sg" {
  name        = "shadowside-devsecops-sg"
  description = "Zero-cost firewall for ShadowSide k3s node"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

output "security_group_id" {
  value = aws_security_group.shadowside_sg.id
}
