data "aws_ssm_parameter" "amazon_linux" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "ec2" {
  for_each = var.instances

  ami           = data.aws_ssm_parameter.amazon_linux.value
  instance_type = each.value.instance_type
  subnet_id     = aws_subnet.subnets[each.value.subnet].id

  tags = {
    Name = each.key
  }
}