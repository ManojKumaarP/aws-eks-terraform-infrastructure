resource "aws_eks_cluster" "main" {
  name     = "${var.project_name}-cluster"
  role_arn = aws_iam_role.eks_cluster.arn
  version  = var.kubernetes_verison

  vpc_config {
    subnet_ids = aws_subnet.private[*].id

    endpoint_private_access = true
    endpoint_public_access  = true
  }

  access_config {
    authentication_mode = "API_AND_CONFIG_MAP"
  }
  tags = merge(local.common_tags, { Name = "${var.project_name}-cluster" }
  )

  depends_on = [aws_iam_role_policy_attachment.eks_cluster_policy]
}
#Adds IAM admin to get eks-cluster Access
resource "aws_eks_access_entry" "kops_admin" {
  cluster_name  = aws_eks_cluster.main.name
  principal_arn = "arn:aws:iam::877326605500:user/kops-admin"
  type          = "STANDARD"

  tags = local.common_tags
}

resource "aws_eks_access_policy_association" "kops_admin" {
  cluster_name  = aws_eks_cluster.main.name
  principal_arn = aws_eks_access_entry.kops_admin.principal_arn

  policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }
}