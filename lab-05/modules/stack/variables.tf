variable "environment" {
  description = "Environment name; also used as a resource-name prefix."
  type        = string
}

variable "image" {
  description = "The immutable GHCR image reference, including sha256 digest."
  type        = string

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "image must be an immutable image reference ending in @sha256:<64 hex characters>."
  }
}

variable "git_sha" {
  description = "Git commit baked into the image."
  type        = string
}

variable "image_digest" {
  description = "Digest of the image deployed to this environment."
  type        = string
}

variable "app_secret" {
  description = "Environment-specific application secret."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.app_secret) > 0
    error_message = "APP_SECRET must be configured as a GitHub Environment secret."
  }
}

variable "db_password" {
  description = "Environment-specific PostgreSQL password."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.db_password) > 0
    error_message = "DB_PASSWORD must be configured as a GitHub Environment secret."
  }
}

variable "cat_greeting" {
  description = "Environment-specific, non-secret application greeting."
  type        = string
}

variable "cats_per_page" {
  description = "Number of catalogue entries returned per page."
  type        = number
}

variable "edge_network_name" {
  description = "Shared network created by the edge Terraform root."
  type        = string
  default     = "catshop-lab-05-edge-network"
}
