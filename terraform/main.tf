terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "taskflow_lab3" {
  name = "taskflow-lab3-network"

  labels {
    label = "managed-by"
    value = "terraform"
  }

  labels {
    label = "lab"
    value = "lab3"
  }
}

resource "docker_image" "nginx" {
  name         = "nginxinc/nginx-unprivileged:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = "taskflow-lab3-nginx"
  image = docker_image.nginx.image_id

  ports {
    internal = 8080
    external = 8088
  }

  networks_advanced {
    name = docker_network.taskflow_lab3.name
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }

  labels {
    label = "lab"
    value = "lab3-updated"
  }

  restart = "unless-stopped"
}

output "nginx_endpoint" {
  description = "URL of the Terraform-managed Nginx container"
  value       = "http://localhost:8088"
}


