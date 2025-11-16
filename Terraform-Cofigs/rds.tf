# DB Subnet Group
resource "aws_db_subnet_group" "default" {
  name       = "main"
  subnet_ids = [
    aws_subnet.database-subnet-1.id,  # ap-south-2a
    aws_subnet.database-subnet-2.id   # ap-south-2b
  ]

  tags = {
    Name = "My DB subnet group"
  }
}

# RDS Instance
resource "aws_db_instance" "default" {
  allocated_storage      = 10
  db_subnet_group_name   = aws_db_subnet_group.default.name
  engine                 = "mysql"
  engine_version         = "8.0.43"
  instance_class         = "db.t3.micro"
  multi_az               = false   # set true only after confirming support
  name                   = "mydb"
  username               = "username"
  password               = "password"
  skip_final_snapshot    = true
  vpc_security_group_ids = [aws_security_group.database-sg.id]
}
