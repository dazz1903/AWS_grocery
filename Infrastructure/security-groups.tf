locals {
  grocerymate_security_groups = {
    alb = {
      id          = "sg-0451adccb9a54a0d8"
      name        = "week3-grocerymate-alb-sg"
      description = "HTTP access for the Week 3 load balancer"
    }
    app = {
      id          = "sg-062347d8f1d33d169"
      name        = "launch-wizard-2"
      description = "launch-wizard-2 created 2026-11-26T08:30:44.772Z"
    }
    rds = {
      id          = "sg-0e499a4ab2de63547"
      name        = "grocerymate-rds-sg"
      description = "grocerymate-rds-sg"
    }
  }
}

resource "aws_security_group" "grocerymate" {
  for_each = local.grocerymate_security_groups

  name        = each.value.name
  description = each.value.description
  vpc_id      = aws_vpc.grocerymate.id
}

import {
  for_each = local.grocerymate_security_groups
  to       = aws_security_group.grocerymate[each.key]
  id       = each.value.id
}