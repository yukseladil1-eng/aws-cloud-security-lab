
resource "aws_network_acl" "private" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "cloud-security-private-nacl"
  }
}

resource "aws_network_acl_rule" "private_outbound_https" {
  network_acl_id = aws_network_acl.private.id
  rule_number    = 100
  egress         = true
  protocol       = "tcp"
  rule_action    = "allow"
  cidr_block     = "10.20.2.0/24"
  from_port      = 443
  to_port        = 443
}

resource "aws_network_acl_rule" "private_inbound_response" {
  network_acl_id = aws_network_acl.private.id
  rule_number    = 100
  egress         = false
  protocol       = "tcp"
  rule_action    = "allow"
  cidr_block     = "10.20.2.0/24"
  from_port      = 1024
  to_port        = 65535
}

resource "aws_network_acl_association" "private" {
  network_acl_id = aws_network_acl.private.id
  subnet_id      = aws_subnet.private.id
}
