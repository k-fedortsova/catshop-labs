output "proxy_name" {
  description = "Proxy container joined to the shared edge network."
  value       = docker_container.proxy.name
}

output "application_names" {
  description = "Names of the two application replicas."
  value       = docker_container.application[*].name
}

output "database_name" {
  description = "Environment-local PostgreSQL container name."
  value       = docker_container.database.name
}

output "private_network_name" {
  description = "Environment-local private network."
  value       = docker_network.private.name
}
