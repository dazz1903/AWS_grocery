variable "grocerymate_ingress_cidrs" {
  description = "Existing IPv4 CIDR ranges for GroceryMate inbound access."
  type = object({
    alb_http = string
    app_http = string
    app_ssh  = string
  })
}

locals {
  grocerymate_cidr_ingress_rules = {
    alb_http = {
      id    = "sgr-0c7104a8324e0bde6"
      group = "alb"
      port  = 80
    }
    app_http = {
      id    = "sgr-0a8a8292cabe3da65"
      group = "app"
      port  = 5000
    }
    app_ssh = {
      id    = "sgr-04fa39900aa4cf462"
      group = "app"
      port  = 22
    }
  }
}

resource "aws_vpc_security_group_ingress_rule" "from_ipv4" {
  for_each = local.grocerymate_cidr_ingress_rules

  security_group_id = aws_security_group.grocerymate[each.value.group].id
  cidr_ipv4         = var.grocerymate_ingress_cidrs[each.key]
  ip_protocol       = "tcp"
  from_port         = each.value.port
  to_port           = each.value.port
}

import {
  for_each = local.grocerymate_cidr_ingress_rules
  to       = aws_vpc_security_group_ingress_rule.from_ipv4[each.key]
  id       = each.value.id
}