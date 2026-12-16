provider "docker" {
  host = var.docker_host
}

resource "docker_network" "edge" {
  name = "catshop-lab-05-edge-network"
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "front_door" {
  name  = "catshop-lab-05-edge"
  image = docker_image.nginx.image_id

  upload {
    content = templatefile("${path.module}/edge.conf.tftpl", {
      integration_proxy = "catshop-lab-05-integration-proxy"
      prod_proxy        = "catshop-lab-05-prod-proxy"
    })
    file    = "/etc/nginx/conf.d/default.conf"
  }

  ports {
    internal = 8080
    external = var.port
    ip       = var.bind_ip
  }

  networks_advanced {
    name = docker_network.edge.name
  }

  restart = "unless-stopped"
}
