// data "aws_iam_user" "principal_user" {
//   user_name = "an_example_user_name"
// }


data "aws_caller_identity" "current" {}

data "aws_iam_role" "cluster_role" {
  name = "c234606a5894423l18987813t1w848934-LabEksClusterRole-tC0MAwsc7JUV"
}

data "aws_iam_role" "node_role" {
  name = "c234606a5894423l18987813t1w848934639-LabEksNodeRole-z3YDTTyRntIl"
}

data "aws_eks_cluster" "cluster" {
  name = aws_eks_cluster.cluster.name
}

data "aws_eks_cluster_auth" "auth" {
  name = aws_eks_cluster.cluster.name
}