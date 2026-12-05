resource "aws_security_group" "demo_ssh" {
  name        = "demo-open-ssh"
  description = "Local security test only"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.20.1.10/32"]
  }
}
