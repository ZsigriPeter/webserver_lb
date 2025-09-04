module "vpc" {
  source = "./modules/vpc"
  aws_region= var.aws_region
  project_name = var.project_name
}

module "security_groups" {
  source = "./modules/security_groups"

  project_name = var.project_name
  vpc_id = module.vpc.vpc_id
}

module "bastion_host" {
  source = "./modules/bastion_host"

  count = var.do_i_want_bastion ? 1 : 0

  subnet_id = module.vpc.public_subnet_id
  vpc_id = module.vpc.vpc_id
  project_name = var.project_name
  key_name = var.key_name
  bastion_sg_id = module.security_groups.bastion_sg_id
}

module "webserver" {
  source = "./modules/webapp_1"

  number_of_webservers = var.number_of_webservers
  subnet_id = module.vpc.private_subnet_id
  vpc_id = module.vpc.vpc_id
  project_name = var.project_name
  key_name = var.key_name
  bastion_sg_id = module.security_groups.bastion_sg_id
  lb_sg_id = module.security_groups.alb_sg_id
  folder_name = var.folder_name
  webservers_sg_id = module.security_groups.webservers_sg_id
}

module "load_balancer" {
  source            = "./modules/load_balancer"

  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  public_subnet_id = module.vpc.public_subnet_id
  webserver_ids     = module.webserver.webserver_ids
  alb_sg_id         = module.security_groups.alb_sg_id
}