module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = var.cluster_name
  kubernetes_version = var.kubernetes_version
vpc_id             = "vpc-06073d4e87f6e0389"
subnet_ids         = [
  "subnet-006646d41fb138f41",
  "subnet-0a2bbd9711bb3a84f",
  "subnet-08e8952290824afe9",
  "subnet-0aedd9e76a94a1ecf"
]
endpoint_public_access = true
  enable_irsa            = true

  #   eks_managed_node_groups = {
  #     linux_nodes = {
  #       instance_types = ["t3.medium"]
  #       desired_size   = 2
  #       min_size       = 1
  #       max_size       = 3
  #       ami_type       = "AL2023_x86_64_STANDARD"
  #     }
  #   }
}

resource "aws_eks_addon" "vpc_cni" {
  cluster_name                = var.cluster_name
  addon_name                  = "vpc-cni"
  resolve_conflicts_on_create = "OVERWRITE"
  tags = {
    Environment = "dev"
    Project     = "monthe-booking"
  }
}

resource "aws_eks_addon" "kube_system" {
  cluster_name                = var.cluster_name
  addon_name                  = "kube-proxy"
  resolve_conflicts_on_create = "OVERWRITE"
  tags = {
    Environment = "dev"
    Project     = "monthe-booking"

  }
}
resource "aws_eks_addon" "coreDNS" {
  cluster_name                = var.cluster_name
  addon_name                  = "coredns"
  resolve_conflicts_on_create = "OVERWRITE"
  tags = {
    Environment = "dev"
    Project     = "monthe-booking"
  }
}

resource "aws_eks_addon" "eks_pod_identity_agent" {
  cluster_name                = var.cluster_name
  addon_name                  = "aws-efs-csi-driver"
  resolve_conflicts_on_create = "OVERWRITE"
  tags = {
    Environment = "dev"
    Project     = "monthe-booking"
  }

}