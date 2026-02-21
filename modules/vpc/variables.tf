variable "vpc_cidr" {
    description = "The CIDR block for the VPC."
    type        = string
    default     = "10.0.0.0/16"
}

variable "instance_tenancy" {
    description = "The instance tenancy option for the VPC. Valid values are 'default' and 'dedicated'."
    type        = string
    default     = "default"
}

variable "vpc_name" {
    description = "The name of the VPC."
    type        = string
    default     = "my-vpc"
}

variable "igw_name" {
    description = "The name of the Internet Gateway."
    type        = string
    default     = "my-igw"
}

variable "public_subnet_cidr" {
    description = "The CIDR block for the public subnet."
    type        = string
    default     = "10.0.1.0/24"
}

variable "public_subnet_name" {
    description = "The name of the public subnet."
    type        = string
    default     = "my-public-subnet"
}

variable "map_public_ip_on_launch" {
    description = "Whether to automatically assign public IP addresses to instances launched in the subnet."
    type        = string
    default     = true
}

variable "private_subnet_cidr" {
    description = "The CIDR block for the private subnet."
    type        = string
    default     = "10.0.2.0/24"
}

variable "private_subnet_name" {
    description = "The name of the private subnet."
    type        = string
    default     = "my-private-subnet"
}

variable "database_subnet_cidr" {
    description = "The CIDR block for the database subnet."
    type        = string
    default     = "10.0.3.0/24"
}

variable "database_subnet_name" {
    description = "The name of the database subnet."
    type        = string
    default     = "my-database-subnet"
}

variable "public_rt_name" {
    description = "The name of the public route table."
    type        = string
    default     = "my-public-rt"
}

variable "nat_gw_name" {
    description = "The name of the NAT Gateway."
    type        = string
    default     = "my-nat-gw"
}

variable "private_rt_name" {
    description = "The name of the private route table."
    type        = string
    default     = "my-private-rt"
}

variable "database_subnet_group" {
    description = "The name of the database subnet group."
    default     = "my-database-subnet-group"
    type        = string
}