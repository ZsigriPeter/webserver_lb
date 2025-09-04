resource "aws_instance" "webservers" {
  count                       = var.number_of_webservers
  ami                         = "ami-0cfde0ea8edd312d4"
  instance_type               = "t2.micro"
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.webservers_sg_id]
  key_name                    = var.key_name
  associate_public_ip_address = false

  user_data = <<-EOF
            #!/bin/bash
            # Update packages
            apt-get update -y
            apt-get upgrade -y

            # Install Node.js (use NodeSource) and unzip & AWS CLI
            apt-get install -y curl unzip python3-pip

            # Install Node.js LTS
            curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
            apt-get install -y nodejs

            # Install AWS CLI (if not already installed)
            pip3 install awscli --upgrade

            # Create app directory
            mkdir -p /opt/myapp
            cd /opt/myapp

            # Download zip from S3
            aws s3 cp s3://${aws_s3_bucket.webapp.bucket}/${var.folder_name}.zip /opt/myapp/${var.folder_name}.zip

            # Extract and install
            unzip -o ${var.folder_name}.zip -d /opt/myapp
            cd /opt/myapp
            npm install

            # Start the app in the background
            npm start &
            EOF



  tags = {
    Name = "${var.project_name}-webserver-${count.index + 1}"
  }
}


resource "aws_s3_bucket" "webapp" {
  bucket = "webapp"
  force_destroy = true
  tags = {
    Name = "${var.project_name}-s3"
  }
}

resource "null_resource" "upload_app" {
  provisioner "local-exec" {
    command = <<EOT
      powershell -Command "Compress-Archive -Path ${path.root}/${var.folder_name}/* -DestinationPath ${path.root}/${var.folder_name}.zip -Force"
      aws s3 cp ${path.root}/${var.folder_name}.zip s3://${aws_s3_bucket.webapp.bucket}/${var.folder_name}.zip
    EOT
  }

  triggers = {
    always_run = timestamp()
  }
}