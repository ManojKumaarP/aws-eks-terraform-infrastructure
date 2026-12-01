variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
}
variable "project_name" {
  description = "The name of the project"
  type        = string
}
variable "Environment" {
  description = "The environment for the deployment (e.g., dev, prod)"
  type        = string
}
variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}
variable "public_subnet_cidr" {
  description = "The CIDR block for the public subnet"
  type        = list(string)
}
variable "private_subnet_cidr" {
  description = "The CIDR block for the private subnet"
  type        = list(string)
}
variable "enable_nat_gateway" {
  description = "Whether to enable a NAT Gateway for private subnets"
  type        = bool
  default     = true
}
variable "k8s_version" {
  description = "K8s Version for EKS cluster"
  type        = string
}
variable "node_instance_types" {
  description = "Ec2 Instances types"
  type        = list(string)
}
variable "node_desired_size" {
  description = "Total Desired number of nodes"
  type        = number
}
variable "node_min_size" {
  description = "Minimum number of worker nodes"
  type        = number
}
variable "node_max_size" {
  description = "Max Number of worker nodes"
  type        = number
}
