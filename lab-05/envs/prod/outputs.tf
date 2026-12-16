output "url" {
  description = "Public Caddy URL for this environment."
  value       = var.public_url
}

output "proxy_name" {
  value = module.stack.proxy_name
}

output "application_names" {
  value = module.stack.application_names
}

output "database_name" {
  value = module.stack.database_name
}
