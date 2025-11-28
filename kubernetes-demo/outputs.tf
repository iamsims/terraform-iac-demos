output "namespace" {
  description = "Kubernetes namespace"
  value       = kubernetes_namespace.app.metadata[0].name
}

output "frontend_service" {
  description = "Frontend service details"
  value = {
    name      = kubernetes_service.frontend.metadata[0].name
    node_port = kubernetes_service.frontend.spec[0].port[0].node_port
  }
}

output "backend_service" {
  description = "Backend service details"
  value = {
    name = kubernetes_service.backend.metadata[0].name
    port = kubernetes_service.backend.spec[0].port[0].port
  }
}

output "access_url" {
  description = "Access the application at this URL"
  value       = "http://localhost:8082"
}

output "hpa_backend" {
  description = "Backend HPA status"
  value = {
    name         = kubernetes_horizontal_pod_autoscaler_v2.backend_hpa.metadata[0].name
    min_replicas = kubernetes_horizontal_pod_autoscaler_v2.backend_hpa.spec[0].min_replicas
    max_replicas = kubernetes_horizontal_pod_autoscaler_v2.backend_hpa.spec[0].max_replicas
  }
}

output "hpa_frontend" {
  description = "Frontend HPA status"
  value = {
    name         = kubernetes_horizontal_pod_autoscaler_v2.frontend_hpa.metadata[0].name
    min_replicas = kubernetes_horizontal_pod_autoscaler_v2.frontend_hpa.spec[0].min_replicas
    max_replicas = kubernetes_horizontal_pod_autoscaler_v2.frontend_hpa.spec[0].max_replicas
  }
}
