terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Pull Nginx image
resource "docker_image" "nginx" {
  name         = var.nginx_image
  keep_locally = false
}

# Create Nginx config file
resource "docker_container" "frontend" {
  name  = "frontend-nginx"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = var.network_name
  }

  ports {
    internal = 80
    external = var.frontend_port
  }

  # Enhancement: Custom nginx config with proxy to backend
  upload {
    content = templatefile("${path.module}/nginx.conf.tpl", {
      backend_host = var.backend_host
      backend_port = var.backend_port
    })
    file = "/etc/nginx/nginx.conf"
  }

  # Simple HTML page
  upload {
    content = <<-EOT
      <!DOCTYPE html>
      <html>
      <head>
          <title>Terraform Docker Demo</title>
          <style>
              body { font-family: Arial; max-width: 800px; margin: 50px auto; padding: 20px; }
              h1 { color: #5C4EE5; }
              .status { padding: 10px; margin: 10px 0; border-radius: 5px; }
              .success { background: #d4edda; color: #155724; }
              .error { background: #f8d7da; color: #721c24; }
              button { padding: 10px 20px; margin: 5px; cursor: pointer; }
          </style>
      </head>
      <body>
          <h1> Terraform Docker Demo</h1>
          <p>Frontend: Nginx | Backend: Python Flask | Database: PostgreSQL</p>
          
          <h2>Test Backend Connection</h2>
          <button onclick="testBackend()">Test Backend API</button>
          <button onclick="testDatabase()">Test Database Connection</button>
          
          <div id="result"></div>

          <script>
              async function testBackend() {
                  const result = document.getElementById('result');
                  try {
                      const response = await fetch('/api/');
                      const data = await response.json();
                      result.className = 'status success';
                      result.innerHTML = '<strong> Backend Connected!</strong><pre>' + 
                          JSON.stringify(data, null, 2) + '</pre>';
                  } catch (error) {
                      result.className = 'status error';
                      result.innerHTML = '<strong>✗ Backend Error:</strong> ' + error.message;
                  }
              }

              async function testDatabase() {
                  const result = document.getElementById('result');
                  try {
                      const response = await fetch('/api/db-test');
                      const data = await response.json();
                      result.className = 'status ' + (response.ok ? 'success' : 'error');
                      result.innerHTML = '<strong>' + 
                          ' Database Status:</strong><pre>' + 
                          JSON.stringify(data, null, 2) + '</pre>';
                  } catch (error) {
                      result.className = 'status error';
                      result.innerHTML = '<strong>✗ Database Error:</strong> ' + error.message;
                  }
              }
          </script>
      </body>
      </html>
    EOT
    file = "/usr/share/nginx/html/index.html"
  }
}
