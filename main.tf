terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "app_net" {
  name = "iac-validation-net"
}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_image" "alpine" {
  name = "alpine:3.22"
}

resource "docker_container" "web" {
  name  = "web"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.app_net.name
  }

  volumes {
    host_path      = abspath("${path.module}/index.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
}

resource "docker_container" "test_client" {
  name    = "test-client"
  image   = docker_image.alpine.image_id
  command = ["sh", "-c", "while true; do sleep 3600; done"]

  networks_advanced {
    name = docker_network.app_net.name
  }
}
