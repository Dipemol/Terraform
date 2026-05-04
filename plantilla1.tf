# Region y proveedor que uso
provider "aws" {
    region = "us-east-1"
}

# Creación de la VPC
resource "aws_vpc" "mi_vpc" {
    cidr_block = "192.168.0.0/16"
    tags = {
        Name = "tf-mi_vpc"
    }
}

# Creación de la subred
resource "aws_subnet" "mi_subnet" {
    vpc_id = aws_vpc.mi_vpc.id
    cidr_block = "192.168.0.0/20"
    tags = {
        Name = "tf-mi_subred"
    }
}

# Creación de la EC2
resource "aws_instance" "mi_ec2" {
    ami           = "ami-0ed094fb1304fd857"
    instance_type = "t3.micro"
    key_name      = "vockey"
    associate_public_ip_address = true
    subnet_id = aws_subnet.mi_subnet.id
    vpc_security_group_ids = [aws_security_group.gs_migrupo.id]
    tags = {
        Name = "tf-mi_ec2"
    }
}

# Creación del grupo de seguridad
resource "aws_security_group" "gs_migrupo" {
    name = "mi_gs"
    vpc_id = aws_vpc.mi_vpc.id
    ingress {
        cidr_blocks = ["0.0.0.0/0"]
        description = "Acceso al puerto 80 desde el exterior"
        from_port = 80
        to_port = 80
        protocol = "TCP"
    }
}