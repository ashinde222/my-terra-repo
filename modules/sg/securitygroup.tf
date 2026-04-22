module "web_sg" {
  source = "terraform-aws-modules/security-group/aws"

  name        = "web-sg"
  description = "Allow HTTP and SSH"
  vpc_id      = var.vpc_id   # ✅ FIXED

  ingress_rules = [
    "http-80-tcp",
    "ssh-tcp"
  ]

  ingress_cidr_blocks = ["0.0.0.0/0"]

  egress_rules = ["all-all"]
}
