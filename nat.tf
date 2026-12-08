resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.lb.id

  subnet_id = aws_subnet.subnets["public1"].id

  tags = {
    Name = "nat-${var.env}"
  }
}