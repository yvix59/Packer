packer {
  required_plugins {
    docker = {
      version = ">= 1.0.8"
      source  = "github.com/hashicorp/docker"
    }
  }
}

source "docker" "ubuntu_2204" {
  image  = "ubuntu:22.04"
  commit = true
}

source "docker" "alpine_319" {
  image  = "alpine:3.19"
  commit = true
}

build {
  name = "multi-os"

  sources = [
    "source.docker.ubuntu_2204",
    "source.docker.alpine_319"
  ]

  provisioner "shell" {
    only = ["docker.ubuntu_2204"]

    inline = [
      "apt-get update",
      "DEBIAN_FRONTEND=noninteractive apt-get install -y curl wget",
      "rm -rf /var/lib/apt/lists/*"
    ]
  }

  provisioner "shell" {
    only = ["docker.alpine_319"]

    inline = [
      "apk add --no-cache curl wget"
    ]
  }

  provisioner "shell" {
    inline = [
      "mkdir -p /home",
      "echo '=== Informations systeme ===' > /home/system-info.txt",
      "cat /etc/os-release >> /home/system-info.txt",
      "echo '' >> /home/system-info.txt",
      "echo '=== Kernel ===' >> /home/system-info.txt",
      "uname -a >> /home/system-info.txt",
      "echo '' >> /home/system-info.txt",
      "echo '=== Outils installes ===' >> /home/system-info.txt",
      "curl --version | head -n 1 >> /home/system-info.txt",
      "wget --version | head -n 1 >> /home/system-info.txt",
      "echo '#!/bin/sh' > /home/show-info.sh",
      "echo 'cat /home/system-info.txt' >> /home/show-info.sh",
      "chmod +x /home/show-info.sh",
      "/home/show-info.sh"
    ]
  }

  post-processor "docker-tag" {
    name       = "tag-ubuntu"
    only       = ["docker.ubuntu_2204"]
    repository = "multi-os-ubuntu"
    tags       = ["latest"]
  }

  post-processor "docker-tag" {
    name       = "tag-alpine"
    only       = ["docker.alpine_319"]
    repository = "multi-os-alpine"
    tags       = ["latest"]
  }
}