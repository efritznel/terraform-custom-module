module "ec2" {
  source                 = "../modules/ec2"
  instance_ami           = "ami-0f3caa1cf4417e51b"
  instance_type          = "t2.micro"
  instance_name          = "dev-web-server"
  user_data              = file("nginx.sh")
  key_pair_name          = "demokeypair"
  vpc_security_group_ids = [module.sg.sg_id]
  subnet_id              = module.vpc.public_subnet_id

}