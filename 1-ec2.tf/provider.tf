terraform {
    required_providers{
        aws ={
            source = "hashicorp/aws"
            version = "6.25.0"
        }
    }

    backend "s3" {
        bucket = "devops-laksh-100s"
        key = "ec2-practice"
        region = "us-east-1"
        # dynamodb_table = "100s-locking"
        use_lockfile = true
    }
}

# primary
provider "aws" {
    region = "us-east-1"
}

# secondary region
provider "aws" {
  alias = "mumbai"  
  region = "ap-south-1"
}

