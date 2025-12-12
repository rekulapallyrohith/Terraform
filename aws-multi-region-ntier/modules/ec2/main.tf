terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}


resource "aws_instance" "web" {
    provider = aws
    ami = var.ami_id
    associate_public_ip_address = true
    instance_type = var.instance_type
    subnet_id = var.subnet_id
    vpc_security_group_ids = [ var.security_group_id ]
    key_name = var.key_name  

    depends_on = [ aws_key_pair.web ]
}

resource "null_resource" "web" {
  triggers = {
    build_id = var.build_id
  }
  
  provisioner "remote-exec" {
        connection {
          host = aws_instance.web.public_ip
          user = "ubuntu"
          private_key = file("~/.ssh/id_ed25519")
        }
        inline = [ 
            "sudo apt update",
            "sudo apt install apache2 -y",
            "sudo apt install tree -y",
            "sudo apt install php -y"
         ]
    }
  depends_on = [ aws_instance.web ] 
}

resource "aws_key_pair" "web" {
    region = var.region
    public_key = file(var.key_path)
    provider = aws
    key_name = var.key_name
}

