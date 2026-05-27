# primary region server
resource "aws_instance" "ec2_prod" {
    ami = local.aws_ami
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.ec2_sg.id]
    root_block_device {
      volume_size = var.volume_size_primary
      volume_type = "gp3"
    }

    tags = merge(
        # var.ec2_tags,
        var.common_tags,
        {
            Name = var.ec2_primary
        }
    )
}

# secondary region server
resource "aws_instance" "ec2_sec" {
    provider = aws.mumbai
    ami = "ami-09ed39e30153c3bf9"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.ec2_sec.id]
    root_block_device {
        volume_size = var.volume_size_secondary
        volume_type = "gp3"
    }

    tags = merge(
        # var.ec2_sec,
        var.common_tags,
        {
            Name = var.ec2_secondary
        }
    )
}

# primary region security group allowing port 22
resource "aws_security_group" "ec2_sg" {
    name = "ec2-primary"
    description = "allow port 22"

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 22
        to_port  = 22
        protocol = "tcp"
        cidr_blocks = ["10.0.0.0/16"]
    }

    tags = {
        Name = var.ec2_primary
    }
}

# secondary region security group allowing port 443
resource "aws_security_group" "ec2_sec" {
    name = "ec2-sec"
    description = "allow port 443"
    provider = aws.mumbai

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["10.0.0.0/16"]
    }

    tags = {
        Name = var.ec2_secondary
    }
}