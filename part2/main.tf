provider "aws" {
  region = var.region
}

resource "aws_security_group" "flask_sg" {
  name = "flask-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 5000
    to_port     = 5000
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

resource "aws_security_group" "node_sg" {
  name = "node-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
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

resource "aws_instance" "flask_ec2" {
  ami                    = "ami-02b8269d5e85954ef"
  instance_type          = "t2.micro"
  key_name               = "arindam2"
  vpc_security_group_ids = [aws_security_group.flask_sg.id]
  user_data              = file("flask_user_data.sh")

  tags = {
    Name = "Flask-Backend-EC2"
  }
}

resource "aws_instance" "node_ec2" {
  ami                    = "ami-02b8269d5e85954ef"
  instance_type          = "t2.micro"
  key_name               = "arindam2"
  vpc_security_group_ids = [aws_security_group.node_sg.id]
  user_data              = file("node_user_data.sh")

  tags = {
    Name = "Express-Frontend-EC2"
  }
}

