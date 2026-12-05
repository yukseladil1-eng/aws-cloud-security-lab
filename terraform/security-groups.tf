
resource "aws_security_group" "private" {
  name        = "cloud-security-private-sg"
  description = "Security group for private cloud lab"
  vpc_id      = aws_vpc.lab.id
}

resource "aws_security_group" "app" {
  name        = "cloud-security-app-sg"
  description = "Security group for application servers"
  vpc_id      = aws_vpc.lab.id
}

resource "aws_vpc_security_group_egress_rule" "private_to_app_https" {
  security_group_id            = aws_security_group.private.id
  referenced_security_group_id = aws_security_group.app.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

resource "aws_vpc_security_group_ingress_rule" "app_from_private_https" {
  security_group_id            = aws_security_group.app.id
  referenced_security_group_id = aws_security_group.private.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
  description                  = "HTTPS from private instances"
}
