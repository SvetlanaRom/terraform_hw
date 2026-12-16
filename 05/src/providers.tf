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

  backend "s3" {
    bucket  = "simple-bucket-okvxb2y2"
    key     = "terraform.tfstate"
    region  = "ru-central1"
    
    # Встроенный механизм блокировок (Terraform >= 1.6)
    # Не требует отдельной базы данных!
    use_lockfile = true
    
    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }
    
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}

provider "yandex" {
  token     = var.token
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.default_zone
}

provider "vault" {
  address         = var.vault_address
  skip_tls_verify = var.vault_skip_tls_verify
  token           = var.vault_token
  # checkov:skip=CKV_SECRET_6: education
}