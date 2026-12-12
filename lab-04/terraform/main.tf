terraform {
  required_version = ">= 1.6.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "= 3.9.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "docker" {
  host = var.docker_host
}

resource "random_password" "postgres" {
  length  = 24
  special = false
}

resource "docker_network" "stack" {
  name = "catshop-${var.name}-network"
}

resource "docker_volume" "postgres_data" {
  name = "catshop-${var.name}-postgres-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "database" {
  name  = "catshop-${var.name}-database"
  image = docker_image.postgres.image_id

  networks_advanced {
    name = docker_network.stack.name
  }

  mounts {
    target = "/var/lib/postgresql/data"
    source = docker_volume.postgres_data.name
    type   = "volume"
  }

  env = [
    "POSTGRES_DB=catshop",
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD=${random_password.postgres.result}",
  ]

  healthcheck {
    test         = ["CMD-SHELL", "pg_isready -U catshop -d catshop"]
    interval     = "3s"
    timeout      = "3s"
    retries      = 20
    start_period = "5s"
  }
}

resource "docker_container" "web" {
  count = 2

  name  = "catshop-${var.name}-web-${count.index}"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.stack.name
  }

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/web.conf.tftpl", {
      listen_port = 8080
    })
  }

}

resource "docker_container" "proxy" {
  name  = "catshop-${var.name}-proxy"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.stack.name
  }

  ports {
    internal = 80
    external = var.port
    ip       = var.bind_ip
  }

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      web_0    = docker_container.web[0].name
      web_1    = docker_container.web[1].name
      app_port = 8080
    })
  }
}
