terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "main" {
  name = "devops-task-net"
}

resource "docker_image" "registry" {
  name = "registry:2"
}

resource "docker_container" "registry" {
  name    = "devops-task-registry"
  image   = docker_image.registry.image_id
  restart = "unless-stopped"

  networks_advanced {
    name = docker_network.main.name
  }

  ports {
    internal = 5000
    external = 5000
    ip       = "127.0.0.1"
  }
}

output "registry_url" {
  value = "localhost:5000"
}
