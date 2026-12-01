module "eks_infrastructure" {
  source       = "./modules"
  aws_region   = var.aws_region
  project_name = var.project_name
  Environment  = var.Environment

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  enable_nat_gateway  = var.enable_nat_gateway
  kubernetes_verison  = var.k8s_version
  node_instance_types = var.node_instance_types
  node_desired_size   = var.node_desired_size
  node_min_size       = var.node_min_size
  node_max_size       = var.node_max_size
}