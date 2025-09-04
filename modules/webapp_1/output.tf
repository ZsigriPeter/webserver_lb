output "webserver_ips" {
  description = "The public IP addresses of the web servers"
  value       = [for instance in aws_instance.webservers : instance.public_ip]
  
}

output "webserver_ids" {
  description = "The IDs of the web server instances"
  value       = [for instance in aws_instance.webservers : instance.id]
}