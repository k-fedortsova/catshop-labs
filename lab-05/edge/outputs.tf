output "url" {
  description = "Public front-door URL."
  value       = var.public_url
}

output "edge_network_name" {
  description = "Shared network joined by the environment proxies."
  value       = docker_network.edge.name
}

output "front_door_name" {
  description = "The only container publishing a host port."
  value       = docker_container.front_door.name
}
