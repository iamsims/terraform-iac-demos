terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}


# Pull Postgres image
resource "docker_image" "postgres" {
  name = var.postgres_image
  keep_locally = false
}

# Create Postgres container
resource "docker_container" "postgres" {
  name  = "postgres-db"
  image = docker_image.postgres.image_id

  networks_advanced {
    name = var.network_name
  }

  env = [
    "POSTGRES_DB=${var.db_name}",
    "POSTGRES_USER=${var.db_user}",
    "POSTGRES_PASSWORD=${var.db_password}"
  ]

  # Enhancement: Health check
  healthcheck {
    test     = ["CMD-SHELL", "pg_isready -U ${var.db_user}"]
    interval = "10s"
    timeout  = "5s"
    retries  = 5
  }

  volumes {
    volume_name    = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql/data"
  }
}

# Persistent volume for database
resource "docker_volume" "postgres_data" {
  name = "postgres-data"
}
