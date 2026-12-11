// LOCAL
// provider "aws" {
//   region = var.region_default
//   skip_credentials_validation = true
//   skip_metadata_api_check     = true
//   skip_requesting_account_id  = true  
//   s3_use_path_style = true
// 
// 
//   endpoints {
//     s3 = "http://localhost:4566"
//     ec2 = "http://localhost:4566"
// 
//   }
// }

terraform {
  required_providers {
    kubectl = {
      source  = "gavinbunney/kubectl"
      version = "1.19.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "2.36.0"
    }
  }
}

provider "aws" {
  region = var.region_default
}

provider "kubectl" {
  host                   = data.aws_eks_cluster.cluster.name
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.auth.token
  load_config_file       = false
}


provider "kubernetes" {
  host                   = data.aws_eks_cluster.cluster.name
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.auth.token
}
