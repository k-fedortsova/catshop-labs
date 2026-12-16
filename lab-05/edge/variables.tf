variable "docker_host" {
  description = "Docker API endpoint supplied by the course certificate action."
  type        = string
}

variable "port" {
  description = "The single public port assigned to this deployment."
  type        = number
}

variable "bind_ip" {
  description = "The front door must bind only to loopback."
  type        = string
  default     = "127.0.0.1"

  validation {
    condition     = var.bind_ip == "127.0.0.1"
    error_message = "The edge listener must bind to 127.0.0.1."
  }
}

variable "public_url" {
  description = "Public Caddy URL for this student's Lab 5 front door."
  type        = string
}
