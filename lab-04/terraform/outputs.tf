output "url" {
  description = "Local URL exposed by the nginx reverse proxy."
  value       = "http://127.0.0.1:${var.port}"
}

output "web_containers" {
  description = "Names of the nginx web replicas registered in the proxy upstream."
  value       = docker_container.web[*].name
}
