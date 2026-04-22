module "vpc" {
  source = "./modules/vpc"
}

module "sg" {
  source = "./modules/sg"

  vpc_id = module.vpc.vpc_id   # ✅ pass VPC
}

module "ec2" {
  source = "./modules/ec2"

  subnet_id = module.vpc.public_subnets[0]   # ✅ pass subnet
  sg_id     = module.sg.security_group_id    # ✅ pass SG
}
