resource "aws_instance" "grocerymate_web" {
  ami                    = "ami-083dedce92603a2ad"
  instance_type          = "t3.micro"
  key_name               = "week3-grocerymate-key-2"
  subnet_id              = aws_subnet.grocerymate["public1"].id
  vpc_security_group_ids = [aws_security_group.grocerymate["app"].id]
  monitoring             = false

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
    http_protocol_ipv6          = "disabled"
    instance_metadata_tags      = "disabled"
  }

  tags = {
    Name = "week3-grocerymate-web"
  }
}

import {
  to = aws_instance.grocerymate_web
  id = "i-05f5775c985c29857"
}