terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "~> 0.266.0"
    }
  }
  required_version = "~>1.16.0"
}

resource "yandex_mdb_mysql_cluster" "my_cluster" {
  name        = var.cluster_name
  environment = var.environment
  network_id  = var.network_id
  version     = var.version_db
  security_group_ids = var.security_group_ids

  resources {
    resource_preset_id = var.resources_db["resource_preset_id"]
    disk_type_id       = var.resources_db["disk_type_id"]
    disk_size          = var.resources_db["disk_size"]
  }

  dynamic "host" {
    for_each = range(var.HA == true ? 2 : 1)
    content {
      zone      = var.zone
      subnet_id = var.subnet_id
    }
  }
}