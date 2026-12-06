output "vpc_id" {
  description = "ID of Custom VPC"
  value=aws_vpc.customVPC.id
}


output "publicSubnets" {
  description = "Public Subnet IDs"
  value=[aws_subnet.publicSubnetA.id,aws_subnet.publicSubnetB.id]
}

output "privateSubnets" {
  description = "Private Subnet IDs"
  value=[aws_subnet.privateSubnetA.id,aws_subnet.privateSubnetB.id]
}

output "alb-sg" {
  description = "ALB Security Group"
  value = aws_security_group.alb_sg.id
}

output "app-sg-id" {
  description = "App Security Group ID"
  value = aws_security_group.app-sg.id
}