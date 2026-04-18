module "iam" {
  source = "./modules/iam"
}

module "vpc" {
  source = "./modules/vpc"
}

module "eks" {
  source = "./modules/eks"

  subnet_ids       = module.vpc.subnet_ids
  role_arn         = module.iam.role_arn
  cluster_role_arn = module.iam.role_arn
}

module "ec2" {
  source = "./modules/ec2"

  vpc_id    = module.vpc.vpc_id
  subnet_id = module.vpc.subnet_ids[0]
  key_name  = "ebs-lab"
  instance_profile_name = module.iam.instance_profile_name

}