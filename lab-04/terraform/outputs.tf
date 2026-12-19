output "url" {
  description = "Public URL assigned to this GitHub account by the course server."
  value       = "https://grizik.tech/k-fedortsova/"
}

output "web_containers" {
  description = "Names of the nginx web replicas registered in the proxy upstream."
  value       = docker_container.web[*].name
}
