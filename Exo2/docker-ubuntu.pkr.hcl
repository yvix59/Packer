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
  name = "packer-tp2"

  sources = [
    "source.docker.ubuntu"
  ]

  provisioner "shell" {
    inline = [
      "echo '${var.file_content}' > /tmp/example.txt",
      "cat /tmp/example.txt"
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