# TODO 4: output the local service URL so health/prediction checks can target it.
output "app_url" {
  value = "http://localhost:8001"
}

output "resource_group" {
  value = "rg-${var.prefix}"
}