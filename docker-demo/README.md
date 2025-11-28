# Docker Terraform Demo

This project uses Terraform to provision a multi-container application with Docker.

## Architecture

- **Frontend**: Nginx web server (port 8080)
- **Backend**: Python Flask API (port 5001)
- **Database**: PostgreSQL 15 (internal only)
- **Network**: Custom Docker bridge network

## Components

### Modules
- `modules/database/` - PostgreSQL container with persistent volume
- `modules/backend/` - Flask API with database connectivity
- `modules/frontend/` - Nginx with reverse proxy to backend

### Enhancements Implemented
1. **Health Checks**: All containers have health checks configured
2. **Persistent Storage**: Database uses Docker volume for data persistence
3. **Container Dependencies**: Proper startup order with `depends_on`

## Prerequisites

- Terraform >= 1.0
- Docker Desktop
- Ports 8080 and 5001 available

## Installation

1. Clone this repository
2. Navigate to `docker-demo/`
3. Copy `terraform.tfvars.example` to `terraform.tfvars`
4. Update variables as needed

## Usage

### Initialize Terraform
```bash
terraform init
```

### Preview changes
```bash
terraform plan
```

### Deploy infrastructure
```bash
terraform apply
```

### Access the application
- Frontend: http://localhost:8080
- Backend API: http://localhost:5001
- Test database connection via web UI

### Destroy infrastructure
```bash
terraform destroy
```

## Testing

### Manual Testing
1. Open http://localhost:8080 in browser
2. Click "Test Backend API" - should show success
3. Click "Test Database Connection" - should show connected

### Command Line Testing
```bash
# Test backend
curl http://localhost:5001

# Test database connectivity
curl http://localhost:5001/db-test

# Check health
curl http://localhost:5001/health
```

### Verify Containers
```bash
docker ps
docker network inspect app-network
docker volume ls
```

## Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `network_name` | Docker network name | `app-network` |
| `db_name` | Database name | `appdb` |
| `db_user` | Database username | `appuser` |
| `db_password` | Database password | (required) |
| `backend_port` | Backend API port | `5001` |
| `frontend_port` | Frontend web port | `8080` |

## Troubleshooting

### Port already in use
If port 5000 is occupied (macOS Control Center), change `backend_port` in `terraform.tfvars`.

### Containers not starting
Check logs:
```bash
docker logs postgres-db
docker logs backend-api
docker logs frontend-nginx
```

### Database connection issues
Wait 10-15 seconds after `terraform apply` for PostgreSQL to fully initialize.

## File Structure
```
docker-demo/
├── main.tf              # Main configuration
├── variables.tf         # Variable definitions
├── outputs.tf           # Output definitions
├── terraform.tfvars     # Variable values (not in git)
├── modules/
│   ├── database/        # PostgreSQL module
│   ├── backend/         # Flask API module
│   └── frontend/        # Nginx module
└── README.md           # This file
```
