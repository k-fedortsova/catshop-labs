resource "docker_network" "private" {
  name = "catshop-lab-05-${var.environment}-private"
}

resource "docker_volume" "database" {
  name = "catshop-lab-05-${var.environment}-postgres-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_container" "database" {
  name  = "catshop-lab-05-${var.environment}-postgres"
  image = docker_image.postgres.image_id

  env = [
    "POSTGRES_DB=catshop",
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD=${var.db_password}",
  ]

  volumes {
    volume_name    = docker_volume.database.name
    container_path = "/var/lib/postgresql/data"
  }

  networks_advanced {
    name = docker_network.private.name
  }

  restart = "unless-stopped"
}

resource "docker_image" "application" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "application" {
  count = 2

  name  = "catshop-lab-05-${var.environment}-app-${count.index}"
  image = docker_image.application.image_id

  env = [
    "APP_ENV=${var.environment}",
    "LOG_LEVEL=info",
    "CAT_GREETING=${var.cat_greeting}",
    "CATS_PER_PAGE=${var.cats_per_page}",
    "APP_SECRET=${var.app_secret}",
    "DATABASE_URL=postgresql://catshop:${urlencode(var.db_password)}@${docker_container.database.name}:5432/catshop",
    "GIT_SHA=${var.git_sha}",
    "IMAGE_DIGEST=${var.image_digest}",
    "DB_RETRIES=30",
    "PORT=8080",
    "INSTANCE_ID=catshop-lab-05-${var.environment}-app-${count.index}",
  ]

  networks_advanced {
    name = docker_network.private.name
  }

  restart = "unless-stopped"
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "proxy" {
  name  = "catshop-lab-05-${var.environment}-proxy"
  image = docker_image.nginx.image_id

  upload {
    content = templatefile("${path.module}/proxy.conf.tftpl", {
      app_hosts = docker_container.application[*].name
    })
    file    = "/etc/nginx/conf.d/default.conf"
  }

  networks_advanced {
    name = docker_network.private.name
  }

  networks_advanced {
    name = var.edge_network_name
  }

  restart = "unless-stopped"
}
