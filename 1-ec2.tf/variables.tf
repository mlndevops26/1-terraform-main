variable "volume_size_primary" {
  type = string
  default = "20"
}

variable "volume_size_secondary" {
  type = string
  default = "20"
}

variable "common_tags" {
    type = map(string)
    default = {
      "project" = "expense"
      "component" = "backend"
      "terraform" = "true"
    }
}

variable "ec2_primary" {
  type = string
  default = "us-east-1"
}

variable "ec2_secondary" {
  type = string
  default = "ap-south-1"
}