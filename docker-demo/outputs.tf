output "frontend_url" {
  description = "Access the application at this URL"
  value       = module.frontend.frontend_url
}

output "backend_url" {
  description = "Backend API URL"
  value       = module.backend.backend_url
}

output "network_name" {
  description = "Docker network name"
  value       = docker_network.app_network.name
}
