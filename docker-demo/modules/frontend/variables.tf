variable "network_name" {
  description = "Docker network name"
  type        = string
}

variable "backend_host" {
  description = "Backend container name"
  type        = string
}

variable "backend_port" {
  description = "Backend service port"
  type        = number
}

variable "frontend_port" {
  description = "Frontend exposed port"
  type        = number
}

variable "nginx_image" {
  description = "Nginx Docker image"
  type        = string
}
