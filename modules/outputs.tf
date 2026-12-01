output "vpc_id" {
  description = "Id Of EKS VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Public subnet ID's"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Private subnet ID's"
  value       = aws_subnet.private[*].id
}

output "availability_zone" {
  description = "Availablity Zones used by vpc"
  value       = local.availability_zones
}

output "nat_gateway_id" {
  description = "Nat Gateway Id's"
  value       = aws_nat_gateway.main[*].id

}
output "eks_cluster_role_arn" {
  description = "EKS Cluster IAM Role ARN"
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_node_role_arn" {
  description = "EKS Node IAM Role ARN"
  value       = aws_iam_role.eks_node.arn
}
output "eks_cluster_name" {
  description = "EKS cluster Name"
  value       = aws_eks_cluster.main.name
}
output "eks_cluster_endpoint" {
  description = "EKS Cluster EndPoint"
  value       = aws_eks_cluster.main.endpoint
}
output "eks_cluster_version" {
  description = "EKS Cluster Version"
  value       = aws_eks_cluster.main.version
}
output "eks_node_node_group_name" {
  description = "Eks managed node group"
  value       = aws_eks_node_group.main.node_group_name
}
output "eks_node_group_status" {
  description = "Eks Managed node group status"
  value       = aws_eks_node_group.main.status
}
output "EKS_Cluster_Access" {
  description = "EKS cluster where KOPS-admin has administrator access"
  value       = aws_eks_access_policy_association.kops_admin.cluster_name
}