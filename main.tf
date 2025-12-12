terraform {
required_providers {
docker = {
source = "kreuzwerker/docker"
version = "~> 3.0.1"
}
}
}

provider "docker" {}


# PostgreSQL
resource "docker_image" "postgres_image" {
  name = "postgres:latest"
}

resource "docker_container" "postgres" {
  name  = "postgres_db"
  image = docker_image.postgres_image.image_id

  ports {
    internal = 5432
    external = var.db_port
  }

  env = [
    "POSTGRES_USER=${var.db_user}",
    "POSTGRES_PASSWORD=${var.db_password}",
    "POSTGRES_DB=${var.db_name}"
  ]
}

resource "docker_image" "app_image" {
  name = "rayenabd/app_web:latest"
}

resource "docker_container" "app" {
  name  = "app_web"
  image = docker_image.app_image.image_id

  ports {
    internal = 80
    external = var.app_port
  }
}
