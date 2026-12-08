resource "aws_eip" "lb" {
  domain = "vpc"
  tags = {
    Name = "lb-${var.env}"
  }

  depends_on = [aws_internet_gateway.igw]
}
