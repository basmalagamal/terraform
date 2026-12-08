
variable "env" {
  description = "The environment for the resources"
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "subnets" {
  default = {
    public1 = {
      cidr = "10.0.1.0/24"
      az   = "eu-north-1a"
    }
    public2 = {
      cidr = "10.0.3.0/24"
      az   = "eu-north-1b"
    }
    private1 = {
      cidr = "10.0.2.0/24"
      az   = "eu-north-1a"
    }
    private2 = {
      cidr = "10.0.4.0/24"
      az   = "eu-north-1b"
    }
  }
}

variable "instances" {
  default = {
    web1 = {
      instance_type = "t3.micro"
      subnet        = "public1"
    }
    web2 = {
      instance_type = "t3.micro"
      subnet        = "public2"
    }
    app1 = {
      instance_type = "t3.micro"
      subnet        = "private1"
    }
    app2 = {
      instance_type = "t3.micro"
      subnet        = "private2"
    }
  }
}

variable "route_tables" {
  default = {
    publicRT ={
      cidr_block = "0.0.0.0/0"
      gateway_id = "aws_internet_gateway.igw.id"
    }
    privateRT ={
      cidr_block = "0.0.0.0/0"
      gateway_id = "aws_nat_gateway.nat.id"
  }
}
}

variable "associations" {
  default = {
    public1 = {
      subnet_id      = "aws_subnet.public1.id"
      route_table_id = "aws_route_table.pubrt.id"
    }
    public2 = {
      subnet_id      = "aws_subnet.public2.id"
      route_table_id = "aws_route_table.pubrt.id"
    }
    private1 = {
      subnet_id      = "aws_subnet.private1.id"
      route_table_id = "aws_route_table.prrt.id"
    }
    private2 = {
      subnet_id      = "aws_subnet.private2.id"
      route_table_id = "aws_route_table.prrt.id"
    }
  }
}
