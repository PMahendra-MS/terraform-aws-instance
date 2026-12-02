resource "aws_instance" "main" {
  instance_type  = var.instance_type
  ami            = data.aws_ami.devops.id
  vpc_security_group_ids = var.sg_id 

  tags = merg (
    var.ec2_tags,
    local.common_tags,
  {
    Name = "${var.project}-${var.environment}-${var.component}"
  }
 )
}
