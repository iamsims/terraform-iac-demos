# Terraform Infrastructure as Code Project

This repository contains two hands-on Terraform projects demonstrating Infrastructure as Code (IaC) concepts using Docker and Kubernetes.

## 📚 Documentation

- **[Docker Demo Documentation](docker-demo/README.md)** - Complete guide for the Docker infrastructure project
- **[Kubernetes Demo Documentation](kubernetes-demo/README.md)** - Complete guide for the Kubernetes project
- **[Project Reflection](REFLECTION.md)** - Detailed learnings, challenges, and insights
- **[Screenshots](screenshots/)** - Visual documentation of working deployments

## Project Structure

```
terraform-project/
├── README.md                    # Project overview (this file)
├── REFLECTION.md                # Detailed project reflection
├── docker-demo/                 # Part 1: Docker infrastructure
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   ├── modules/
│   │   ├── database/           # PostgreSQL module
│   │   ├── backend/            # Flask API module
│   │   └── frontend/           # Nginx module
│   └── README.md               # Docker demo documentation
├── kubernetes-demo/             # Part 2: Kubernetes infrastructure
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── README.md               # Kubernetes demo documentation
└── screenshots/                 # Visual documentation
```

## Projects Overview

### Part 1: Docker Demo
**Goal**: Provision a multi-container application using Terraform and Docker

**Stack**:
- Frontend: Nginx (port 8080)
- Backend: Python Flask API (port 5001)
- Database: PostgreSQL 15
- Custom Docker network

**Enhancements**:
- Health checks on all containers
- Persistent storage with Docker volumes
- Container startup dependencies

[View Docker Demo Documentation](docker-demo/README.md)

### Part 2: Kubernetes Demo
**Goal**: Manage Kubernetes resources using Terraform on a k3d cluster

**Stack**:
- Frontend: Nginx (2-5 replicas)
- Backend: HTTP Echo service (2-5 replicas)
- Kubernetes namespace isolation

**Enhancements**:
- Horizontal Pod Autoscaling (HPA)
- ConfigMaps for configuration management
- Resource requests and limits
- Liveness and readiness probes

[View Kubernetes Demo Documentation](kubernetes-demo/README.md)

## Quick Start

### Prerequisites
- Terraform >= 1.0
- Docker Desktop
- kubectl
- k3d

### Docker Demo
```bash
cd docker-demo
terraform init
terraform apply
# Access: http://localhost:8080
```

### Kubernetes Demo
```bash
# Create k3d cluster
k3d cluster create terraform-demo --api-port 6550 -p "8082:30080@agent:0" --agents 2

# Deploy with Terraform
cd kubernetes-demo
terraform init
terraform apply
# Access: http://localhost:8082
```

## Docker vs Kubernetes Comparison

| Feature | Docker Demo | Kubernetes Demo |
|---------|-------------|-----------------|
| **Orchestration** | Docker containers | Kubernetes pods |
| **Scaling** | Manual (fixed replicas) | Automatic (HPA) |
| **Load Balancing** | Docker networking | Kubernetes Services |
| **Configuration** | Environment variables | ConfigMaps |
| **High Availability** | Single containers | Multi-replica deployments |
| **Health Monitoring** | Docker health checks | Liveness/Readiness probes |
| **Complexity** | Simpler, direct | Production-grade patterns |

## Project Reflection

For a detailed reflection on learnings, challenges, and insights from this project, see [REFLECTION.md](REFLECTION.md).

## Testing

Both projects include comprehensive testing instructions in their respective READMEs:
- [Docker Demo Testing](docker-demo/README.md#testing)
- [Kubernetes Demo Testing](kubernetes-demo/README.md#testing)

## Cleanup

### Docker Demo
```bash
cd docker-demo
terraform destroy
```

### Kubernetes Demo
```bash
cd kubernetes-demo
terraform destroy
k3d cluster delete terraform-demo
```

## Screenshots

Screenshots demonstrating successful deployment and testing are available in the [screenshots/](screenshots/) directory.

## Author

Created as part of Cloud Computing coursework, demonstrating Infrastructure as Code principles with Terraform.