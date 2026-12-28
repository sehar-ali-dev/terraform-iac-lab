terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "ubuntu" {
  name         = "ubuntu:22.04"
  keep_locally = true
}

resource "docker_container" "droplet_sim" {
  name    = "local-droplet"
  image   = docker_image.ubuntu.image_id
  command = ["sleep", "infinity"]

  ports {
    internal = 80
    external = 8080
  }

  provisioner "local-exec" {
    command = "ansible-playbook -i inventory.ini playbook.yml"
  }
}

output "container_name" {
  value = docker_container.droplet_sim.name
}

output "access_url" {
  value = "http://localhost:8080"
}
