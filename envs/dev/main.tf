module "vpc" {
  source         = "../../modules/vpc"
  vpc-cidr-block = "192.168.0.0/16"
  vpc-name       = "Dev-vpc"
}