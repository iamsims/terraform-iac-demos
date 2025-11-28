variable "network_name" {
  description = "Name of the Docker network"
  type        = string
  default     = "app-network"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "appdb"
}

variable "db_user" {
  description = "Database user"
  type        = string
  default     = "appuser"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "postgres_image" {
  description = "Postgres Docker image"
  type        = string
  default     = "postgres:15-alpine"
}

variable "backend_image" {
  description = "Backend Docker image"
  type        = string
  default     = "python:3.11-slim"
}

variable "nginx_image" {
  description = "Nginx Docker image"
  type        = string
  default     = "nginx:alpine"
}

variable "backend_port" {
  description = "Backend service port"
  type        = number
  default     = 5000
}

variable "frontend_port" {
  description = "Frontend exposed port"
  type        = number
  default     = 8080
}
