terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.2.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "app" {
  name = "app-net"
}

resource "docker_image" "flask" {
  name = "iac-flask:local"

  build {
    context = abspath("${path.module}/app")
  }

  triggers = {
    app          = filesha256("${path.module}/app/app.py")
    dockerfile   = filesha256("${path.module}/app/Dockerfile")
    requirements = filesha256("${path.module}/app/requirements.txt")
  }
}

resource "docker_container" "flask" {
  name  = "flask"
  image = docker_image.flask.image_id

  networks_advanced {
    name = docker_network.app.name
  }
}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_container" "nginx" {
  name  = "nginx"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.app.name
  }

  mounts {
    type      = "bind"
    source    = abspath("${path.module}/nginx/nginx.conf")
    target    = "/etc/nginx/nginx.conf"
    read_only = true
  }

  ports {
    internal = 80
    external = 8080
    ip       = "127.0.0.1"
  }
}
