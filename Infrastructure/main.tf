resource "aws_vpc" "grocerymate" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "week3-grocerymate-vpc"
  }
}

import {
  to = aws_vpc.grocerymate
  id = "vpc-0ed53da575c437a6a"
}