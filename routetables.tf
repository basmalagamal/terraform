#public table
resource "aws_route_table" "table" {
for_each = var.route_tables
 vpc_id = aws_vpc.vpc.id
    
    route {
        cidr_block = each.value.cidr_block
        gateway_id = aws_internet_gateway.igw.id
    }

    tags = {
        Name = "each.key-${var.env}"
    }
}



#associations
resource "aws_route_table_association" "association" {
  for_each = var.associations

  subnet_id = aws_subnet.subnets[each.key].id

  route_table_id = (
    startswith(each.key, "public")
    ? aws_route_table.table["publicRT"].id
    : aws_route_table.table["privateRT"].id
  )
}