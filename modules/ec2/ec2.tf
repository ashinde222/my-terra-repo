module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "single-instance"

  instance_type = "t3.micro"
  key_name      = "Linuxpem"
  monitoring    = true

  subnet_id = var.subnet_id   # ✅ FIXED

  vpc_security_group_ids = [var.sg_id]   # ✅ FIXED

  associate_public_ip_address = true

  user_data = <<-EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
echo "<h1>Welcome Ajay! Terraform HTTPD Server is Working</h1>" > /var/www/html/index.html
EOF

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}
