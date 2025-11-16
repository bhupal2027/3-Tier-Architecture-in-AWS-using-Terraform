# 🚀 Three‑Tier Architecture on AWS Using Terraform

A complete end‑to‑end project demonstrating how to deploy a production‑grade **three‑tier architecture** on **Amazon Web Services** using **Terraform (IaC)**.

---

## 📘 Table of Contents

* [Overview](#overview)
* [What is Terraform?](#what-is-terraform)
* [Architecture Diagram](#architecture-diagram)
* [Prerequisites](#prerequisites)
* [Project Structure](#project-structure)
* [Step-by-Step Implementation](#step-by-step-implementation)
* [Terraform Commands](#terraform-commands)
* [Verification](#verification)
* [Resources Created](#resources-created)

---

## 🧾 Overview

This project builds a complete **3‑tier AWS infrastructure**:

* **Presentation Tier** → EC2 Web Servers
* **Application Tier** → Private App Subnets
* **Data Tier** → RDS MySQL Database
* **Application Load Balancer** distributes traffic
* Fully automated with **Terraform**

---

## 🔧 What is Terraform?

Terraform is an open‑source Infrastructure as Code (IaC) tool used to provision and manage cloud environments through declarative configuration files.
It supports multi‑cloud and hybrid architectures.

---

## 🗺 Architecture Diagram

```
Users → ALB → EC2 Web Tier → App Subnets → RDS Database
```

(You can add a PNG diagram later if you want.)

---

## ✅ Prerequisites

* AWS Account
* Terraform Installed
* AWS Access & Secret Key
* Basic knowledge of AWS networking

---

## 📂 Project Structure

```
├── vpc.tf
├── subnet.tf
├── igw.tf
├── route_table_public.tf
├── ec2.tf
├── web_sg.tf
├── database_sg.tf
├── alb.tf
├── rds.tf
├── outputs.tf
├── vars.tf
└── data.sh
```

---

## 🛠 Step-by-Step Implementation

Below are the files and their purpose.

### **1️⃣ vpc.tf – Create VPC**

```hcl
resource "aws_vpc" "demovpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"
  tags = { Name = "Demo VPC" }
}
```

---

### **2️⃣ subnet.tf – Create Public, Application & Database Subnets**

```hcl
resource "aws_subnet" "public-subnet-1" {
  vpc_id                  = aws_vpc.demovpc.id
  cidr_block              = var.public_subnet1_cidr
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-2a"
  tags = { Name = "Public Subnet 1" }
}
```

(Full subnet code included in original notes.)

---

### **3️⃣ igw.tf – Create Internet Gateway**

```hcl
resource "aws_internet_gateway" "demogateway" {
  vpc_id = aws_vpc.demovpc.id
}
```

---

### **4️⃣ route_table_public.tf – Route Table for Public Subnets**

```hcl
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.demovpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.demogateway.id
  }
}
```

---

### **5️⃣ ec2.tf – EC2 Instance Deployment**

```hcl
resource "aws_instance" "demoinstance" {
  ami                         = "ami-07a65c5821dc8290c"
  instance_type               = "t3.micro"
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.demosg.id]
  subnet_id                   = aws_subnet.public-subnet-1.id
  associate_public_ip_address = true
  user_data                   = file("data.sh")

  tags = { Name = "Public Instance 1" }
}
```

---

### **6️⃣ web_sg.tf – Security Group for Web Tier**

```hcl
resource "aws_security_group" "demosg" {
  vpc_id = aws_vpc.demovpc.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
```

---

### **7️⃣ database_sg.tf – Database Security Group**

```hcl
resource "aws_security_group" "database-sg" {
  vpc_id = aws_vpc.demovpc.id

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.demosg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
```

---

### **8️⃣ alb.tf – External Application Load Balancer**

```hcl
resource "aws_lb" "external-alb" {
  name               = "external-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.demosg.id]
  subnets = [
    aws_subnet.public-subnet-1.id,
    aws_subnet.public-subnet-2.id
  ]
}
```

---

### **9️⃣ rds.tf – MySQL RDS Instance**

```hcl
resource "aws_db_instance" "default" {
  allocated_storage      = 10
  engine                 = "mysql"
  engine_version         = "8.0.43"
  instance_class         = "db.t3.micro"
  username               = "username"
  password               = "password"
  skip_final_snapshot    = true
  db_subnet_group_name   = aws_db_subnet_group.default.name
  vpc_security_group_ids = [aws_security_group.database-sg.id]
}
```

---

### **🔟 outputs.tf – Output Values**

```hcl
output "lb_dns_name" {
  description = "Load Balancer DNS"
  value       = aws_lb.external-alb.dns_name
}
```

---

### **1️⃣1️⃣ vars.tf – Variables File**

Contains:

* region
* VPC CIDRs
* subnet CIDRs
* instance type
* key name
* common tags

---

### **1️⃣2️⃣ data.sh – User Data Script (Apache Web Server)**

```bash
#!/bin/bash
yum update -y
yum install -y httpd.x86_64
systemctl enable --now httpd
echo "Hello World from $(hostname -f)" > /var/www/html/index.html
```

---

## ▶️ Terraform Commands

```
terraform init
terraform plan
terraform apply
```

---

## 🔍 Verification

After deployment:

* Check EC2 instances
* Check VPC & subnets
* Check ALB
* Copy ALB DNS → open in browser

You should see:

```
Hello World from <instance-hostname>
```

---

## 🏁 Resources Created

✔ VPC
✔ Public + Private Subnets
✔ Internet Gateway
✔ Route Tables
✔ EC2 Instances
✔ Application Load Balancer
✔ Security Groups
✔ RDS MySQL Database
✔ Output values

---

## 🎉 Done!

Your full three-tier AWS infrastructure is now deployed using Terraform.
