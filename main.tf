// This is the code for vpc

resource "aws_vpc" "my-vpc" {
  cidr_block = "10.0.0.0/16" //class B 65k

  tags = {
    Name = "Terraform-Vpc"
    env = "Dev"
  }
}
// internet gateway

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.my-vpc.id

  tags = {
    Name = "Terraform-IGW"
  }
}

// subnet creation
resource "aws_subnet" "public1" {
  vpc_id     = aws_vpc.my-vpc.id  
  cidr_block = "10.0.1.0/24"  // class c 254 ips
  availability_zone = "us-east-1a"
  tags = {
    Name = "Terraform-public-sub1"
  }
}

resource "aws_subnet" "public2" {
  vpc_id     = aws_vpc.my-vpc.id  
  cidr_block = "10.0.2.0/24"  // class c 254 ips
  availability_zone = "us-east-1b"
  tags = {
    Name = "Terraform-public-sub2"
  }
}

// subnet creation private
resource "aws_subnet" "private1" {
  vpc_id     = aws_vpc.my-vpc.id  
  cidr_block = "10.0.3.0/24"  // class c 254 ips
  availability_zone = "us-east-1a"
  tags = {
    Name = "Terraform-private-sub1"
  }
}

resource "aws_subnet" "private2" {
  vpc_id     = aws_vpc.my-vpc.id  
  cidr_block = "10.0.4.0/24"  // class c 254 ips
  availability_zone = "us-east-1b"
  tags = {
    Name = "Terraform-private-sub2"
  }
}