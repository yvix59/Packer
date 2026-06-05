packer {
  required_plugins {
    docker = {
      version = ">= 1.0.8"
      source  = "github.com/hashicorp/docker"
    }
  }
}

source "docker" "node_app" {
  image  = "node:20-bookworm-slim"
  commit = true

  changes = [
    "WORKDIR /app",
    "EXPOSE 3000",
    "ENV PASSPHRASE mysecretphrase",
    "CMD [\"npm\", \"start\"]"
  ]
}

build {
  name = "node-api-app"

  sources = [
    "source.docker.node_app"
  ]

  provisioner "shell" {
    inline = [
      "apt-get update",
      "apt-get install -y git",
      "git clone https://gitlab.com/vm-marvelab/ci-cd.git /app",
      "cd /app",
      "npm install",
      "rm -rf /var/lib/apt/lists/*"
    ]
  }

  post-processor "docker-tag" {
    repository = "node-api-app"
    tags       = ["latest"]
  }
}