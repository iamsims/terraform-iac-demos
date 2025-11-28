terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
  required_version = ">= 1.0"
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

# Custom Docker network
resource "docker_network" "app_network" {
  name = var.network_name
}


module "database" {
  source = "./modules/database"
  
  network_name    = docker_network.app_network.name
  db_name         = var.db_name
  db_user         = var.db_user
  db_password     = var.db_password
  postgres_image  = var.postgres_image
}


# Backend module
module "backend" {
  source = "./modules/backend"
  
  network_name    = docker_network.app_network.name
  db_host         = module.database.container_name
  db_name         = var.db_name
  db_user         = var.db_user
  db_password     = var.db_password
  backend_image   = var.backend_image
  backend_port    = var.backend_port
  
  depends_on = [module.database]
}

# Frontend module
module "frontend" {
  source = "./modules/frontend"
  
  network_name    = docker_network.app_network.name
  backend_host    = module.backend.container_name
  backend_port    = var.backend_port
  frontend_port   = var.frontend_port
  nginx_image     = var.nginx_image
  
  depends_on = [module.backend]
}


