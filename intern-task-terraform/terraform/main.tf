locals {
  app_source = "${path.module}/../../intern-task-app"
  app_port   = 5000
}

resource "aws_instance" "app" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.app.id]

  user_data = replace(templatefile("${path.module}/cloud-init.sh.tftpl", {
    app_port       = local.app_port
    dockerfile_b64 = filebase64("${local.app_source}/Dockerfile")
    app_source_b64 = filebase64("${local.app_source}/app/app.py")
  }), "\r\n", "\n")

  lifecycle {
    # Bootstrap is only used for new instances. Editing it leaves existing
    # instances running with their original first-boot configuration.
    ignore_changes = [user_data]
  }

  depends_on = [
    aws_route_table_association.public,
    aws_vpc_security_group_egress_rule.bootstrap,
  ]

  tags = {
    Name = "intern-task-app"
  }
}
