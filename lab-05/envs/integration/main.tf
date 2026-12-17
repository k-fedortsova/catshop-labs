provider "docker" {
  host = var.docker_host
}

module "stack" {
  source = "../../modules/stack"

  environment       = "integration"
  image             = var.image
  git_sha           = var.git_sha
  image_digest      = var.image_digest
  app_secret        = var.app_secret
  db_password       = var.db_password
  cat_greeting      = var.cat_greeting
  cats_per_page     = 2
  edge_network_name = "catshop-lab-05-edge-network"
}
