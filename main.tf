module "networking" {
  source = "./modules/regional/network"

  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  nat_subnet_index   = var.nat_subnet_index
}

module "ec2" {
  source = "./modules/regional/instance"

  project                   = var.project
  vpc_id                    = module.networking.vpc_id
  public_subnet_ids         = module.networking.public_subnet_ids
  private_subnet_ids        = module.networking.private_subnet_ids
  bastion_ami               = var.bastion_ami
  bastion_instance_type     = var.bastion_instance_type
  private_ami               = var.private_ami
  private_instance_type     = var.private_instance_type
  public_subnet_index       = var.public_subnet_index
  private_subnet_index      = var.private_subnet_index
  key_name                  = var.key_name
  bastion_allowed_ssh_cidrs = var.bastion_allowed_ssh_cidrs
}

module "s3" {
  source = "./modules/global/bucket"

  project                 = var.project
  ec2_role_arn            = module.ec2.ec2_role_arn
  enable_versioning       = var.enable_versioning
  block_public_acls       = var.block_public_acls
  block_public_policy     = var.block_public_policy
  ignore_public_acls      = var.ignore_public_acls
  restrict_public_buckets = var.restrict_public_buckets
}
