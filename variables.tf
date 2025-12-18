variable "aws_region" {
  description = "this is region specified for AWS Region"
  default = "eu-west-1"
}

variable "aws_ec2_ami_id" {
    description = "this is AMI id for ubuntu instance"
    default = "ami-0ecb62995f68bb549"
}

variable "aws_instance_count" {
  description = "this shows how many instances needed"
  default = 1
}

variable "aws_root_volume_size" {
  description = "this is volume size"
  default = 10
}

variable "aws_ec2_instance_type" {
  description = "this is the instance type needed"
  default = "t2.micro"
}
