output "app_url" {
  value = "http://localhost:${var.app_port}/"
}

output "db_port" {
  value = var.db_port
}
