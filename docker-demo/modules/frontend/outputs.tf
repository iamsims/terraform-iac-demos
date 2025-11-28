output "container_name" {
  description = "Frontend container name"
  value       = docker_container.frontend.name
}

output "container_id" {
  description = "Frontend container ID"
  value       = docker_container.frontend.id
}

output "frontend_url" {
  description = "Frontend URL"
  value       = "http://localhost:${var.frontend_port}"
}
