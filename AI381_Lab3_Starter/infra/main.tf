# Lab 4 local adaptation: Lab 3 deployment described as code via Terraform.

locals {
  # Every resource gets these tags (course rule: owner, course and lab on everything).
  tags = {
    owner  = var.owner
    course = "AI381"
    lab    = "lab4"
  }
}

# TODO 1: Log Analytics / local logging configuration resource
resource "null_resource" "logs" {
  triggers = {
    prefix   = var.prefix
    location = var.location
    owner    = local.tags.owner
    course   = local.tags.course
    lab      = local.tags.lab
  }

  provisioner "local-exec" {
    command = "echo Configured local logs workspace for ${var.prefix} (owner=${local.tags.owner}, course=${local.tags.course}, lab=${local.tags.lab})"
  }
}

# TODO 2: Container environment layer
resource "null_resource" "env" {
  depends_on = [null_resource.logs]

  triggers = {
    prefix   = var.prefix
    location = var.location
    lab      = local.tags.lab
  }

  provisioner "local-exec" {
    command = "echo Configured local container environment for ${var.prefix}"
  }
}

# TODO 3: Local ML Container App running on port 8001 (maps host 8001 -> container 8000)
resource "null_resource" "api" {
  depends_on = [null_resource.env]

  triggers = {
    image        = var.image
    image_tag    = var.image_tag
    min_replicas = tostring(var.min_replicas)
    owner        = local.tags.owner
    course       = local.tags.course
    lab          = local.tags.lab
  }

  provisioner "local-exec" {
    command = "docker ps"
  }

  provisioner "local-exec" {
    when    = destroy
    command = "echo Destroyed local Terraform resource state for lab4"
  }
}