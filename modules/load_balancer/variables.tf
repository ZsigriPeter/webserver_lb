variable "project_name" {
  description = "The name of the project to prefix resources with"
  type        = string
}

variable "vpc_id" {
  description = "The ID of the VPC where the load balancer will be deployed"
  type        = string
}

variable "public_subnet_id" {
  description = "List of public subnet IDs for the load balancer"
  type        = string
}
variable "webserver_ids" {
  type        = list(string)
  description = "List of EC2 instance IDs for web servers"
}

variable "alb_sg_id" {
  description = "The security group ID for the ALB"
  type        = string
  
}