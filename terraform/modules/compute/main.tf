# Compute Module - EC2 Instance with Application Deployment
# This module creates the EC2 instance and deploys the Flask application

resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [var.security_group_id]
  subnet_id              = var.subnet_id

  tags = {
    Name = "${var.project_name}-web-server"
  }

  # Connection for provisioners
  connection {
    type        = "ssh"
    user        = var.ssh_user
    private_key = file(var.private_key_path)
    host        = self.public_ip
  }

  # Copy Flask application files
  provisioner "file" {
    source      = var.app_source_path
    destination = "/home/${var.ssh_user}/app.py"
  }

  provisioner "file" {
    source      = var.template_source_path
    destination = "/home/${var.ssh_user}/index.html"
  }

  # Install dependencies and start application
  provisioner "remote-exec" {
    inline = [
      "echo 'Starting application deployment...'",
      "sudo apt update -y",
      "sudo apt-get install -y python3-pip",
      "mkdir -p /home/${var.ssh_user}/templates",
      "mv /home/${var.ssh_user}/index.html /home/${var.ssh_user}/templates/",
      "cd /home/${var.ssh_user}",
      "sudo pip3 install flask",
      "sudo nohup python3 app.py > /tmp/app.log 2>&1 < /dev/null &",
      "sleep 2",
      "echo 'Application deployment complete!'"
    ]
  }
}
