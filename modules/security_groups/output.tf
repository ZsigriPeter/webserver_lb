output "alb_sg_id" {
  value = aws_security_group.alb_sg.id
  
}

output "webservers_sg_id" {
  value = aws_security_group.webservers_sg.id
  
}

output "bastion_sg_id" {
  value = aws_security_group.bastion_sg.id
  
}   