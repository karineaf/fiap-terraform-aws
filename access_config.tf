resource "aws_eks_access_entry" "access_entry" {
  cluster_name  = aws_eks_cluster.cluster.name
  principal_arn = data.aws_caller_identity.current.arn
  // principal_arn     =data.aws_iam_user.principal_user.arn
  kubernetes_groups = ["group-11soat", "group-profs"]
  type              = "STANDARD"
}


resource "aws_eks_access_policy_association" "access_policy_association" {
  cluster_name  = aws_eks_cluster.cluster.name
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  principal_arn = data.aws_caller_identity.current.arn
  // principal_arn     =data.aws_iam_user.principal_user.arn

  access_scope {
    type = "cluster"
  }
}
