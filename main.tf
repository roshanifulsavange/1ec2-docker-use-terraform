resource "aws_instance" "deep" {
    ami           = "ami-0e3c0368ae603fc18"
    instance_type = "t3.micro"
  user_data = <<-EOF
    #!/bin/bash
    set -eux
    apt-get update -y
    apt-get install -y docker.io
    systemctl enable docker
    systemctl start docker
    usermod -aG docker ubuntu
  EOF
    count = 2

    tags = {
        Name = "deep-instance"
    }
  
}
