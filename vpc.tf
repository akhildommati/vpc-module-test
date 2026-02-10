module "vpc" {
  #source              = "../terraform-aws-vpc"
  source = "git::https://github.com/akhildommati/terraform-aws-vpc.git?ref=main" # we can also use git source for module
# after changing the source to git, we need to run terraform init again to download the module from git
  project_name        =var.project_name
  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  database_subnet_cidrs = var.database_subnet_cidrs
  common_tags         = var.common_tags
  vpc_tags            = var.vpc_tags
  is_peering_required = true
}