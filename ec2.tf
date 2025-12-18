data "aws_ami" "os_image" {
  owners = ["099720109477"]
  most_recent = true

  filter {
    name = "state"
    values = ["available"]
  }

  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd/*amd64*"]
  }
}


resource "aws_key_pair" "my-key" {
  key_name = "terrakey"
  public_key = file("terrakey.pub")
}

resource "aws_default_vpc" "default" {
  
}


resource "aws_security_group" "my_security_group" {
  name = "my security"
  description = "this is SG created by TF"
  vpc_id = aws_default_vpc.default.id

  ingress {
    description = "allow access to SSH port 22"
    from_port = 22
    to_port = 22
    protocol  = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
   description = "allow access to HTTP port 80"
    from_port = 80
    to_port = 80
    protocol  = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "allow all outgoing traffic"
    to_port = 0
    from_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "my_instance" {
  count = var.aws_instance_count
  ami = data.aws_ami.os_image.id
  instance_type = var.aws_ec2_instance_type
  security_groups = [aws_security_group.my_security_group.name]
  key_name = aws_key_pair.my-key.key_name
  root_block_device {
    volume_size = var.aws_root_volume_size
    volume_type = "gp3"
  }
}
