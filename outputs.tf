output "vpc_id" {
  description = "EKS VPC ID"
  value       = module.eks_infrastructure.vpc_id

}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.eks_infrastructure.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.eks_infrastructure.private_subnet_ids
}

output "availability_zone" {
  description = "Availability Zones"
  value       = module.eks_infrastructure.availability_zone
}

output "nat_gateway_ids" {
  description = "NAT Gateway IDs"
  value       = module.eks_infrastructure.nat_gateway_id
}

output "eks_cluster_role_arn" {
  description = "EKS Cluster IAM Role ARN"
  value       = module.eks_infrastructure.eks_cluster_role_arn
}

output "eks_node_role_arn" {
  description = "EKS Node IAM Role ARN"
  value       = module.eks_infrastructure.eks_node_role_arn
}
output "eks_cluster_name" {
  description = "EKS Cluster Name"
  value       = module.eks_infrastructure.eks_cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS Cluster API Endpoint"
  value       = module.eks_infrastructure.eks_cluster_endpoint
}

output "eks_cluster_version" {
  description = "EKS Kubernetes Version"
  value       = module.eks_infrastructure.eks_cluster_version
}
output "eks_node_group_name" {
  description = "EKS Managed Node Group Name"
  value       = module.eks_infrastructure.eks_node_node_group_name
}
output "eks_node_group_status" {
  description = "EKS Managed Node Group Name"
  value       = module.eks_infrastructure.eks_node_group_status
}
output "eks-cluster-access" {
  description = "eks-kops-admin-cluster access"
  value       = module.eks_infrastructure.EKS_Cluster_Access

}