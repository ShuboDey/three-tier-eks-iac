terraform {
  backend "s3" {
    bucket = "shubodey-eks-tfstate-bucket"
    key    = "eks/terraform.tfstate"
    region = "eu-west-2"
  }
}
