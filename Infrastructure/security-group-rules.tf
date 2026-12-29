resource "aws_vpc_security_group_ingress_rule" "app_from_alb" {
  security_group_id            = aws_security_group.grocerymate["app"].id
  referenced_security_group_id = aws_security_group.grocerymate["alb"].id
  ip_protocol                  = "tcp"
  from_port                    = 5000
  to_port                      = 5000
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_app" {
  security_group_id            = aws_security_group.grocerymate["rds"].id
  referenced_security_group_id = aws_security_group.grocerymate["app"].id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}

import {
  to = aws_vpc_security_group_ingress_rule.app_from_alb
  id = "sgr-06b6d652d70409bb8"
}

import {
  to = aws_vpc_security_group_ingress_rule.rds_from_app
  id = "sgr-03841f6c2407cf541"
}

locals {
  grocerymate_egress_rule_ids = {
    alb = "sgr-0e34351b3036d4497"
    app = "sgr-0c6d2ff8c7a56b259"
    rds = "sgr-0bb543525ddcf480b"
  }
}

resource "aws_vpc_security_group_egress_rule" "allow_all_ipv4" {
  for_each = local.grocerymate_egress_rule_ids

  security_group_id = aws_security_group.grocerymate[each.key].id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

import {
  for_each = local.grocerymate_egress_rule_ids
  to       = aws_vpc_security_group_egress_rule.allow_all_ipv4[each.key]
  id       = each.value
}