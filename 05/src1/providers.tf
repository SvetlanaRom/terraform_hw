terraform {
  required_version = "~>1.16.0"

  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "~> 0.266.0"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "~> 5.14.0"
    }
  }
}

provider "yandex" {
  token     = var.token
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.default_zone
}
