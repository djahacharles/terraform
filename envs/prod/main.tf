module "vpc" {
  source         = "../../modules/vpc"
  vpc-cidr-block = "172.120.0.0/16"
  vpc-name       = "Prod-vpc"
}