data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

# Security Group
resource "aws_security_group" "portfolio_sg" {
  name        = "terraform-portfolio-sg"
  description = "Allow SSH access to portfolio server"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }
  ingress {
    description = "Portfolio application access"
    from_port   = 8081
    to_port     = 8081
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-Portfolio-SG"
  }
}

# EC2 Instance
resource "aws_instance" "portfolio_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  key_name               = "prot"
  vpc_security_group_ids = [aws_security_group.portfolio_sg.id]

  tags = {
    Name        = "Terraform-Portfolio-Server"
    Environment = "Development"
  }
}

