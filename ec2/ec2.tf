resource "aws_security_group" "allow_http" {
  name        = "allow_http"
  description = "Allow inbound SSH traffic"

   ingress {
    description = var.description
    from_port   = var.ingress_port
    to_port     = var.ingress_port
    protocol    = var.ingress_protocol
    cidr_blocks = var.ci_cdr
  }

    egress {
    description = var.description
    from_port   = var.outgress_port
    to_port     = var.outgress_port
    protocol    = "-1" # "-1" means all protocols
    cidr_blocks = var.ci_cdr
  }

  tags = var.tags
}

resource "aws_instance" "kohls" {
    for_each = toset(var.instance_name)
    ami = data.aws_ami.kohls.id
    vpc_security_group_ids= [aws_security_group.allow_http.id]
    
    instance_type = each.value !="db"? "t3.micro" : "t3.small"
}