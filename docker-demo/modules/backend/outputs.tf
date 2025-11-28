output "container_name" {
  description = "Backend container name"
  value       = docker_container.backend.name
}

output "container_id" {
  description = "Backend container ID"
  value       = docker_container.backend.id
}

output "backend_url" {
  description = "Backend URL"
  value       = "http://localhost:${var.backend_port}"
}
