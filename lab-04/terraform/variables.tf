variable "docker_host" {
  description = "Docker daemon endpoint supplied by the deployment workflow."
  type        = string
}

variable "port" {
  description = "Host port published by the reverse proxy."
  type        = number
}

variable "bind_ip" {
  description = "Host interface on which the reverse proxy listens."
  type        = string
}

variable "name" {
  description = "Unique suffix used to name this lab's Docker resources."
  type        = string
  default     = "lab-04"
}

