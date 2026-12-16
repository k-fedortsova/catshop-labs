variable "docker_host" {
  description = "Docker API endpoint supplied by the course certificate action."
  type        = string
}

variable "image" {
  description = "Immutable GHCR image reference including its digest."
  type        = string
}

variable "git_sha" {
  description = "Git commit baked into the application image."
  type        = string
}

variable "image_digest" {
  description = "Digest of the one image promoted through both environments."
  type        = string
}

variable "db_password" {
  description = "PostgreSQL password from this GitHub Environment's secrets."
  type        = string
  sensitive   = true
}

variable "app_secret" {
  description = "Application secret from this GitHub Environment's secrets."
  type        = string
  sensitive   = true
}

variable "cat_greeting" {
  description = "Non-secret greeting from this GitHub Environment's variables."
  type        = string
}

variable "public_url" {
  description = "Public URL for this environment."
  type        = string
}
