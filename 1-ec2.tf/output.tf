# instance id of us-east-1
output "instance_id_east" {
  value = aws_instance.ec2_prod.id
}

# instance id of ap-south-1
output "instance_id_south" {
  value = aws_instance.ec2_sec.id
}

# security group id of us-east-1
output "sg_east_id" {
  value = aws_security_group.ec2_sg.id
}

# security group id of ap-south-1
output "sg-south_id" {
  value = aws_security_group.ec2_sec.id
}