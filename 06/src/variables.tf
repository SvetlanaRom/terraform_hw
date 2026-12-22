#cloud vars
variable "token" {
  type        = string
  description = "OAuth-token; https://cloud.yandex.ru/docs/iam/concepts/authorization/oauth-token"
}

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

# common vm vars
variable "vm_platform_type" {
  type        = string
  default     = "standard-v3"
  description = "platform type for VMs"
}

variable "metadata" {
  type = map(object({
    ssh-user = string
    serial-port-enable = number
  }))
  default = {
    metadata = {
      ssh-user = "ubuntu"
      serial-port-enable = 1
    }
  }
  description = "metadata for VMs"
}

variable "vm_preemptible" {
  type        = bool
  default     = true
  description = "use preemptible instance or not for VMs"
}

variable "vms_image" {
  type        = string
  default     = "ubuntu-2404-lts-oslogin"
  description = "image for VMs"
}

locals {
  ssh_key = file("${path.module}/id_ed25519.pub")
}

variable "vm_data" {
  type = map(object({
    name          = string
    cores         = number
    memory        = number
    core_fraction = number
    nat          = bool
  })) 
  default = {
    vm_web = {
      name          = "vm-web"
      cores         = 2
      memory        = 1
      core_fraction = 20
      nat           = true
    },
  }
  description = "data for VMs"   
}

variable "ssh_private_key" {
  type = string
  description = "path to private ssh key"
}

# vars for vpc
variable "vpc_name" {
  type        = string
  default     = "network"
  description = "name for vpc"
}

variable "subnet_data" {
  type = map(object({
    name          = string
    zone          = string
    cidr          = string
  })) 
  default = {
    web = {
      name          = "web-subnet"
      zone          = "ru-central1-a"
      cidr          = "10.10.0.0/24"
    }
    db = {
      name          = "db-subnet"
      zone          = "ru-central1-a"
      cidr          = "10.20.0.0/24"
    }
  }
  description = "data for subnets"
}

# variable "security_group_ingress_db" {
#   description = "secrules ingress"
#   type = list(object(
#     {
#       protocol       = string
#       description    = string
#       v4_cidr_blocks = list(string)
#       port           = optional(number)
#       from_port      = optional(number)
#       to_port        = optional(number)
#   }))
# }

variable "security_group_ingress_web" {
  description = "secrules ingress"
  type = list(object(
    {
      protocol       = string
      description    = string
      v4_cidr_blocks = list(string)
      port           = optional(number)
      from_port      = optional(number)
      to_port        = optional(number)
  }))
  default = [
    {
      protocol       = "TCP"
      description    = "разрешить входящий ssh"
      v4_cidr_blocks = ["95.165.142.245/32"]
      port           = 22
    },
    {
      protocol       = "TCP"
      description    = "разрешить входящий  http"
      v4_cidr_blocks = ["0.0.0.0/0"]
      port           = 8090
    },
  ]
}

variable "security_group_egress" {
  description = "secrules egress"
  type = list(object(
    {
      protocol       = string
      description    = string
      v4_cidr_blocks = list(string)
      port           = optional(number)
      from_port      = optional(number)
      to_port        = optional(number)
  }))
  default = [
    { 
      protocol       = "TCP"
      description    = "разрешить весь исходящий трафик"
      v4_cidr_blocks = ["0.0.0.0/0"]
      from_port      = 0
      to_port        = 65365
    }
  ]
}

variable "security_name" {
  type = map(string)
  default = {
    web = "web-sg"
    db  = "db-sg"
  }
}
# vars for vm db
variable "cluster_name" {
  type = string
  default = "my-cluster"
  description = "name for cluster"
}

variable "environment" {
  type = string
  default = "PRESTABLE"
  description = "environment for cluster"
}

variable "version_db" {
  type = string
  default = "8.4"
  description = "version of MySQL"
}

variable "resources_db" {
  type = object({
    resource_preset_id = string
    disk_type_id = string
    disk_size = number
  })
  default = {
    resource_preset_id = "s2.micro"
    disk_type_id       = "network-hdd"
    disk_size          = 10
  }
  description = "resources for cluster"
}

variable "db_env" {
  type = map(string)
  sensitive = true
  description = "environment variables (db_user, db_user_password, db_name, db_table) for database"
}

variable "user_roles" {
  type = list(string)
  default = ["ALL"]
  description = "roles for database user"
}

variable "authentication_plugin" {
  type = string
  default = "MYSQL_NATIVE_PASSWORD"
  description = "authentication plugin for database user"
}

# vars for vm web

# vars for registry
variable "service_account_name" {
  type        = string
  default     = "vm-registry-sa"
  description = "name for registry"
}

variable "registry_name" {
  type        = string
  default     = "test-registry"
  description = "name for registry"
}

# locals
locals {
  db_env = {
    db_user = var.db_env["db_user"]
    db_user_password = data.yandex_lockbox_secret_version_entry.db_password.text_value
    db_name = var.db_env["db_name"]
    db_table = var.db_env["db_table"]
    db_host = yandex_mdb_mysql_cluster.my_cluster.host[0].fqdn
  }
  security_group_ingress_db = [
    {
      protocol       = "TCP"
      description    = "разрешить входящий ssh"
      v4_cidr_blocks = ["95.165.142.245/32"]
      port           = 22
    },
    {
      protocol       = "TCP"
      description    = "разрешить входящий доступ к базе данных"
      v4_cidr_blocks = [var.subnet_data["web"]["cidr"]]
      port           = 3306
    },
  ]
  lockbox_data_secrets = {
    data_1 = {
      key_1 = "db_passwd"
      text_value_1 = var.db_env["db_user_password"]
    }
  }
}

# lockbox
variable "lockbox_secret_name" {
  type        = string
  default     = "db-secret"
  description = "name for lockbox secret"
}