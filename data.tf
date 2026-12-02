data "aws_ami" "devops" {
  most_recent = true
  owners  = ["973714476881"]

  filter {
    name = "name"
    values = ["Redhat-9-DevOps-Practice"]

  }
   
  fileter {
    name = "virtualization-type"
    values = ["hvm"]
  }

}

output "ami_id" {
    value = data.aws_ami.devops.is
}