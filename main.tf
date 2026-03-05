resource "aws_instance" "public" {
  ami                         = "ami-0ac0e4288aa341886"
  instance_type               = "t2.micro"
  subnet_id                   = "subnet-07613369be510e0d0"  #Public Subnet ID, e.g. subnet-xxxxxxxxxxx
  associate_public_ip_address = true
  key_name                    = "kuankm-terraform-ec2-030326-key" #Change to your keyname, e.g. jazeel-key-pair
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
 
  tags = {
   Name = "${var.name}-ec2"
    }

    #Name = "kuankm-terraform-ec2-030326"    #Prefix your own name, e.g. jazeel-ec2
  
}

resource "aws_security_group" "allow_ssh" {
  name        = "kuankm-terraform-ec2-030326ate-sg" #Security group name, e.g. jazeel-terraform-security-group
  description = "Allow SSH inbound"
  vpc_id      = data.aws_vpc.selected.id  #VPC ID (Same VPC as your EC2 subnet above), E.g. vpc-xxxxxxx
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_ssh.id
  cidr_ipv4         = "0.0.0.0/0"  
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
