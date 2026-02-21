variable "instance_ami" {
  description = "The AMI ID to use for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "The type of EC2 instance to create"
  type        = string
  default     = "t2.micro"
}

variable "instance_name" {
  description = "The name tag for the EC2 instance"
  type        = string
  default     = "demo-instance"
}

variable "user_data" {
  description = "user data"
  default = ""
  type = string
}

variable "key_pair_name" {
  description = "key pair name"
  type = string
}

variable "vpc_security_group_ids" {
  description = "sg ids"
  default = []
  type = list(string)
}

variable "subnet_id" {
  description = "subnet id"
  default = ""
  type = string
}
