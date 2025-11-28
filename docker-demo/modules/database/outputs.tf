output "container_name" {
  description = "Database container name"
  value       = docker_container.postgres.name
}

output "container_id" {
  description = "Database container ID"
  value       = docker_container.postgres.id
}
