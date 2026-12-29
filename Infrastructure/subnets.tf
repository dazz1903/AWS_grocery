locals {
  grocerymate_subnets = {
    public1 = {
      id   = "subnet-02eac7bde523a8007"
      cidr = "10.0.0.0/20"
      az   = "eu-north-1a"
    }
    public2 = {
      id   = "subnet-0037ea76c1120e7bd"
      cidr = "10.0.16.0/20"
      az   = "eu-north-1b"
    }
    private1 = {
      id   = "subnet-0399c09b22531b6e3"
      cidr = "10.0.128.0/20"
      az   = "eu-north-1a"
    }
    private2 = {
      id   = "subnet-0a29c1526332c82ae"
      cidr = "10.0.144.0/20"
      az   = "eu-north-1b"
    }
  }
}

resource "aws_subnet" "grocerymate" {
  for_each = local.grocerymate_subnets

  vpc_id                  = aws_vpc.grocerymate.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = false

  tags = {
    Name = "week3-grocerymate-subnet-${each.key}-${each.value.az}"
  }
}

import {
  for_each = local.grocerymate_subnets
  to       = aws_subnet.grocerymate[each.key]
  id       = each.value.id
}