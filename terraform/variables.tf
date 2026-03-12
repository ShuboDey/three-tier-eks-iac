variable "cluster_name" {
  type    = string
  default = "my-eks-cluster"
}

variable "cluster_version" {
  type    = number
  default = 1.31
}

variable "region" {
  type    = string
  default = "eu-west-2"
}

variable "availability_zones" {
  type    = list
  default = ["eu-west-2a", "eu-west-2b"]
}

variable "addons" {
  type = list(object({
    name    = string
    version = string
  }))

  default = [
    {
      name    = "kube-proxy"
      version = "v1.31.0-eksbuild.5"
    },
    {
      name    = "vpc-cni"
      version = "v1.18.3-eksbuild.3"
    },
    {
      name    = "coredns"
      version = "v1.11.3-eksbuild.1"
    },
    {
      name    = "aws-ebs-csi-driver"
      version = "v1.35.0-eksbuild.1"
    }
  ]
}
