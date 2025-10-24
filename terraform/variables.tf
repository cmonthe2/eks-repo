variable "cluster_name" {
  description = "The name of the EKS cluster"
  type        = string
  default     = "monthe-booking-eks-cluster"
}

variable "kubernetes_version" {
  description = "The version of Kubernetes to use"
  type        = string
  default     = "1.34"
}