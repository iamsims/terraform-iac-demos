# Kubernetes Terraform Demo

This project uses Terraform to manage resources in a Kubernetes cluster (k3d).

## Architecture

- **Frontend**: Nginx web server (2-5 replicas with HPA)
- **Backend**: HTTP Echo service (2-5 replicas with HPA)
- **Namespace**: terraform-app (isolated environment)
- **Services**: ClusterIP (backend) and NodePort (frontend)

## Components

### Resources Created
- 1 Namespace with labels
- 2 ConfigMaps (application config and frontend HTML)
- 2 Deployments (frontend and backend)
- 2 Services (ClusterIP and NodePort)
- 2 Horizontal Pod Autoscalers

### Enhancements Implemented
1. **Horizontal Pod Autoscaling (HPA)**: Automatically scales pods based on CPU (50%) and memory (70%) usage
2. **ConfigMaps**: Externalized configuration for easy updates without rebuilding images
3. **Resource Limits**: CPU and memory requests/limits for better resource management
4. **Health Probes**: Liveness and readiness probes for backend pods

## Prerequisites

- Terraform >= 1.0
- kubectl
- k3d (or kind)
- Port 8082 available

## Installation

### 1. Create k3d Cluster
```bash
k3d cluster create terraform-demo --api-port 6550 -p "8082:30080@agent:0" --agents 2
```

### 2. Verify Cluster
```bash
kubectl cluster-info
kubectl get nodes
```

### 3. Deploy with Terraform
```bash
cd kubernetes-demo
terraform init
terraform plan
terraform apply
```

## Usage

### Access the Application

- Frontend: http://localhost:8082
- Click "Call Backend API" to test connectivity

### View Resources
```bash
# All resources
kubectl get all -n terraform-app

# Pods
kubectl get pods -n terraform-app

# Services
kubectl get svc -n terraform-app

# HPA status
kubectl get hpa -n terraform-app

# ConfigMaps
kubectl get configmaps -n terraform-app
```

### Watch HPA in Action
```bash
# Watch HPA continuously
kubectl get hpa -n terraform-app -w

# Generate load to trigger scaling
kubectl run -n terraform-app load-generator --image=busybox --restart=Never -- /bin/sh -c "while true; do wget -q -O- http://backend-service; done"

# Stop load test
kubectl delete pod -n terraform-app load-generator
```

## Testing

### Manual Testing

1. Access http://localhost:8082
2. Click "Call Backend API" - should return "Hello from Kubernetes Backend!"
3. Verify page shows correct replica counts

### Command Line Testing
```bash
# Test frontend
curl http://localhost:8082

# Test backend API through frontend proxy
curl http://localhost:8082/api

# Test backend directly (requires port-forward)
kubectl port-forward -n terraform-app svc/backend-service 8083:80
curl http://localhost:8083
```

### Check Pod Logs
```bash
# Frontend logs
kubectl logs -n terraform-app -l app=frontend --tail=20

# Backend logs
kubectl logs -n terraform-app -l app=backend --tail=20
```

### Describe Resources
```bash
kubectl describe deployment -n terraform-app backend
kubectl describe hpa -n terraform-app backend-hpa
```

## Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `namespace` | Kubernetes namespace | `terraform-app` |
| `backend_replicas` | Initial backend replicas | `2` |
| `frontend_replicas` | Initial frontend replicas | `2` |

HPA will automatically scale between 2-5 replicas based on load.

## Troubleshooting

### Pods not starting
```bash
kubectl describe pod -n terraform-app <pod-name>
kubectl logs -n terraform-app <pod-name>
```

### HPA showing `<unknown>`

Wait 1-2 minutes for metrics server to collect data. The k3d cluster includes metrics-server by default.

### Can't access application
```bash
# Verify service
kubectl get svc -n terraform-app frontend-service

# Check NodePort
kubectl get svc -n terraform-app frontend-service -o jsonpath='{.spec.ports[0].nodePort}'

# Verify k3d port mapping
k3d cluster list
```

### ConfigMap changes not applying
```bash
# Restart pods to pick up ConfigMap changes
kubectl rollout restart deployment -n terraform-app frontend
kubectl rollout restart deployment -n terraform-app backend
```

## Cleanup
```bash
# Destroy Terraform resources
terraform destroy

# Delete k3d cluster
k3d cluster delete terraform-demo
```

## File Structure
```
kubernetes-demo/
├── main.tf              # Main Kubernetes resources
├── variables.tf         # Variable definitions
├── outputs.tf           # Output definitions
├── terraform.tfvars     # Variable values (optional)
└── README.md           # This file
```
