data "aws_ami" "debian" {
  most_recent = true

  filter {
    name   = "name"
    values = var.ami_names
  }

  owners = var.ami_owners
}

resource "aws_instance" "kubernetes_the_hard_way_vm" {
  ami           = data.aws_ami.debian.id
  instance_type = "t3.small"
	
	root_block_device {
		volume_size = var.root_volume_size
	}
	
  tags = {
    Name = var.name
  }
}

