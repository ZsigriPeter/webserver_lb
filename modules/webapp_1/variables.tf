variable "number_of_webservers" {
  description = "Number of webservers to create"
  type        = number
}

variable "subnet_id" {
  description = "The VPC Subnet ID to launch the instance in"
  type        = string
}
variable "vpc_id" {
  description = "The VPC ID to launch the instance in"
  type        = string
}

variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "key_name" {
  description = "The name of the key pair to use for the instance"
  type        = string
}

variable "bastion_sg_id" {
  description = "The security group ID of the bastion host"
  type        = string
}

variable "lb_sg_id" {
  description = "The security group ID of the load balancer"
  type        = string
}

variable "folder_name" {
  description = "The name of the folder in the S3 bucket containing the web app"
  type        = string
  
}

variable "webservers_sg_id" {
  description = "The security group ID for the webservers"
  type        = string
}
