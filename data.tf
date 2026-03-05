data "aws_vpc" "selected" {
 filter {
   name   = "tag:Name"
   values = ["default-vpc"] # to be replaced with your VPC name
 }
}
