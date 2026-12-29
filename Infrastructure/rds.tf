resource "aws_db_subnet_group" "grocerymate" {
  name        = "grocerymate-db-subnets"
  description = "grocerymate-db-subnets"

  subnet_ids = [
    aws_subnet.grocerymate["private1"].id,
    aws_subnet.grocerymate["private2"].id,
  ]
}

resource "aws_db_instance" "grocerymate" {
  identifier               = "database-1"
  engine                   = "postgres"
  engine_version           = "18.3"
  engine_lifecycle_support = "open-source-rds-extended-support-disabled"
  instance_class           = "db.t4g.micro"
  username                 = "postgres"
  port                     = 5432
  parameter_group_name     = "default.postgres18"

  allocated_storage     = 20
  max_allocated_storage = 1000
  storage_type          = "gp2"
  storage_encrypted     = true

  availability_zone      = "eu-north-1b"
  multi_az               = false
  publicly_accessible    = false
  db_subnet_group_name   = aws_db_subnet_group.grocerymate.name
  vpc_security_group_ids = [aws_security_group.grocerymate["rds"].id]

  backup_retention_period      = 1
  backup_window                = "04:23-04:53"
  maintenance_window           = "sun:23:12-sun:23:42"
  auto_minor_version_upgrade   = true
  deletion_protection          = false
  copy_tags_to_snapshot        = true
  performance_insights_enabled = true
  skip_final_snapshot          = true
}

import {
  to = aws_db_subnet_group.grocerymate
  id = "grocerymate-db-subnets"
}

import {
  to = aws_db_instance.grocerymate
  id = "database-1"
}