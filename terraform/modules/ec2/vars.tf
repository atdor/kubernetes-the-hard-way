variable "instance_type" {
	type = string
	default = "t3.small"
	description = "Type of the EC2 instance to use"
}

variable "name" {
	type = string
	default = "node"
	description = "Name prefix for the worker machine"
}

variable "ami_names" {
	type = list(string)
	default = ["debian-12-amd64-*"]
	description = "AMI name prefix"
}

variable "ami_owners" {
	type = list(string)
	default = ["aws-marketplace"]
	description = "Owners of the AMI"
}

variable "root_volume_size" {
	type = number
	default = 30
	description = "Volume size of the root volume in GiB"
}
