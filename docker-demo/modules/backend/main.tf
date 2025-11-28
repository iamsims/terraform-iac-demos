terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Pull Python image
resource "docker_image" "backend" {
  name         = var.backend_image
  keep_locally = false
}

# Create backend container
resource "docker_container" "backend" {
  name  = "backend-api"
  image = docker_image.backend.image_id

  networks_advanced {
    name = var.network_name
  }

  env = [
    "DB_HOST=${var.db_host}",
    "DB_NAME=${var.db_name}",
    "DB_USER=${var.db_user}",
    "DB_PASSWORD=${var.db_password}",
    "PORT=${var.backend_port}"
  ]

  ports {
    internal = var.backend_port
    external = var.backend_port
  }

  # Enhancement: Health check
  healthcheck {
    test     = ["CMD", "python", "-c", "import http.client; conn = http.client.HTTPConnection('localhost', ${var.backend_port}); conn.request('GET', '/health'); r = conn.getresponse(); exit(0 if r.status == 200 else 1)"]
    interval = "30s"
    timeout  = "10s"
    retries  = 3
  }

  # Simple Flask app inline
  command = [
    "sh", "-c",
    <<-EOT
      pip install flask psycopg2-binary > /dev/null 2>&1 &&
      python -c '
from flask import Flask, jsonify
import psycopg2
import os

app = Flask(__name__)

@app.route("/health")
def health():
    return jsonify({"status": "healthy"}), 200

@app.route("/")
def home():
    return jsonify({
        "message": "Backend API is running!",
        "database": os.getenv("DB_NAME"),
        "host": os.getenv("DB_HOST")
    }), 200

@app.route("/db-test")
def db_test():
    try:
        conn = psycopg2.connect(
            host=os.getenv("DB_HOST"),
            database=os.getenv("DB_NAME"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD")
        )
        conn.close()
        return jsonify({"database": "connected"}), 200
    except Exception as e:
        return jsonify({"database": "error", "message": str(e)}), 500

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", 5000)))
      '
    EOT
  ]
}
