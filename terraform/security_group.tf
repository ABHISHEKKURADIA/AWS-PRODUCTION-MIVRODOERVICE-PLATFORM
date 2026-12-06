resource "aws_security_group" "alb_sg" {
  name="alb-public-sg"
  description = "Allow HTTP and HTTPS inbound traffic"
  vpc_id = aws_vpc.customVPC.id
  ingress {
    description = "Allow HTTPS Traffic"
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP Traffic"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name="alb-public-sg"
  }
}


resource "aws_security_group" "app-sg" {
  name="app-private-sg"
  description = "Allow traffic only from Security Group"
  vpc_id = aws_vpc.customVPC.id

  ingress {
    description = "Allow Node.js microservice traffic only from ALB"
    from_port = 3000
    to_port = 3000
    protocol = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    description = "Allow all outbond traffic"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name="app-private-sg"
  }
}