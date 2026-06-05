packer {
  required_plugins {
    docker = {
      version = ">= 1.0.8"
      source  = "github.com/hashicorp/docker"
    }
  }
}

source "docker" "ubuntu" {
  image  = "ubuntu:focal"
  commit = true
}

build {
  name = "packer-tp3"

  sources = [
    "source.docker.ubuntu"
  ]

  provisioner "shell" {
    inline = [
      "echo '${var.file_content}' > /tmp/example.txt",
      "cat /tmp/example.txt"
    ]
  }

  provisioner "file" {
    source      = "welcome.txt"
    destination = "/home/welcome.txt"
  }

  provisioner "shell" {
    inline = [
      "echo '--- Verification du fichier welcome.txt ---'",
      "ls -l /home/",
      "cat /home/welcome.txt"
    ]
  }

  post-processor "docker-tag" {
    repository = var.image_name
    tags       = var.image_tags
  }

  post-processor "manifest" {
    output     = "manifest.json"
    strip_path = true
  }
}