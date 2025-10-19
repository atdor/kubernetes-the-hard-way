provider "aws" {
	region = "us-east-1"
}

module "worker" {
	source = "./modules/ec2"
		
	instance_type = "t3.small"
	root_volume_size = 20

	count = 2
	name = "node-0${count.index}"
}

module "master" {
	source = "./modules/ec2"

	instance_type = "t3.small"
	root_volume_size = 20

	count = 1
	name = "master-0${count.index}"
}

module "jumpbox" {
	source = "./modules/ec2"
	
	instance_type = "t3.nano"
	root_volume_size = 10

	name = "jumphost"
}
