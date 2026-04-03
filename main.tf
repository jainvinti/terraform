data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_key_pair" "deployer" {
  key_name   = var.key_name
  public_key = file(pathexpand(var.public_key_path))
}

module "ec2_instance" {
  count  = 4
  source = "./modules/ec2"

  ami              = data.aws_ami.amazon_linux.id
  instance_type    = var.instance_type
  name             = "${var.instance_name}-${count.index + 1}"
  key_name         = aws_key_pair.deployer.key_name
  ssh_allowed_cidr = var.ssh_allowed_cidr
}