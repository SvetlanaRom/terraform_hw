resource "yandex_mdb_mysql_cluster" "my_cluster" {
  name        = var.cluster_name
  environment = var.environment
  network_id  = yandex_vpc_network.develop.id
  version     = var.version_db
  security_group_ids = [yandex_vpc_security_group.db.id]

  resources {
    resource_preset_id = var.resources_db["resource_preset_id"]
    disk_type_id       = var.resources_db["disk_type_id"]
    disk_size          = var.resources_db["disk_size"]
  }

  host {
      zone      = var.subnet_data["db"]["zone"]
      subnet_id = yandex_vpc_subnet.db.id
  }
}

resource "yandex_mdb_mysql_user" "my_user" {
  cluster_id = yandex_mdb_mysql_cluster.my_cluster.id
  name       = local.db_env["db_user"]
  password   = local.db_env["db_user_password"]

  permission {
    database_name = yandex_mdb_mysql_database.my_db.name
    roles         = var.user_roles
  }

  authentication_plugin = var.authentication_plugin
}

resource "yandex_mdb_mysql_database" "my_db" {
  cluster_id = yandex_mdb_mysql_cluster.my_cluster.id
  name       = local.db_env["db_name"]
}
