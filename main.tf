variable "instance_names" {
  type    = list(string)
  default = ["frontend", "backend", "database"]
}

provider "aws" {
  region = "us-east-1"
  profile = "terraform-admin"
}

resource "aws_instance" "my_ec2" {
  count         = length(var.instance_names)
  ami           = "ami-0c02fb55956c7d316" 
  instance_type = "t3.micro"

  tags = { Name = "MyTerraformEC2-${var.instance_names[count.index]}" }
}

