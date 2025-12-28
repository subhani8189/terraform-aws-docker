resource "aws_instance" "docker_ec2" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = var.instance_type
  key_name               = "subbu"
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.sg.id]

  user_data = file("docker.sh")

  tags = {
    Name = "Docker-EC2"
  }
}
