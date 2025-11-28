variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
  default     = "terraform-app"
}

variable "backend_replicas" {
  description = "Number of backend pod replicas"
  type        = number
  default     = 2
}

variable "frontend_replicas" {
  description = "Number of frontend pod replicas"
  type        = number
  default     = 2
}
