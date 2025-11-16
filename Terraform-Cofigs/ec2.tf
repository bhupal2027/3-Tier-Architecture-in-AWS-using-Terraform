resource "aws_instance" "demoinstance" {
  ami                         = "ami-07a65c5821dc8290c"
  instance_type               = "t3.micro"
  key_name                    = "Bhupal"
  vpc_security_group_ids      = [aws_security_group.demosg.id]
  subnet_id                   = aws_subnet.public-subnet-1.id
  associate_public_ip_address = true
  user_data                   = file("data.sh")

  tags = {
    Name = "Public Instance 1"
  }
}

resource "aws_instance" "demoinstance1" {
  ami                         = "ami-07a65c5821dc8290c"
  instance_type               = "t3.micro"
  key_name                    = "Bhupal"
  vpc_security_group_ids      = [aws_security_group.demosg.id]
  subnet_id                   = aws_subnet.public-subnet-2.id
  associate_public_ip_address = true
  user_data                   = file("data.sh")

  tags = {
    Name = "Public Instance 2"
  }
}
