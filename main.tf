module "vpc" {
  source     = "./modules/vpc"
  cidr_block = var.cidr_block
  vpc_name = var.vpc_name
  public_subnet_cidr = var.public_subnet_cidr
  az1 = var.az1
}

module "ec2" {
  source        = "./modules/ec2"
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_id
  instance_name = var.instance_name
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = var.bucket_name
}