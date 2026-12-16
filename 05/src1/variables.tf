###cloud vars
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

##  test vars
# variable "ip_address" {
#   type        = string
#   default     = "1920.1680.0.1"
#   description = "ip-адрес"
#   validation {
#     condition     = can(cidrhost("${var.ip_address}/32", 0))
#     error_message = "ip_address must be a valid IPv4 address"
#   }
# }

# variable "list_ip_address" {
#   type        = list(string)
#   default     = ["192.168.0.1", "1.1.1.1", "1270.0.0.1"]
#   description = "список ip-адресов"
#   validation {
#     condition     = alltrue([for ip in var.list_ip_address : can(cidrhost("${ip}/32", 0))])
#     error_message = "list_ip_address must contain valid IPv4 addresses"
#   }
# }

# variable "uppercase_string" {
#   type        = string
#   default     = "ghgGGJjkmmK"
#   description = "проверка, что строка не содержит символов верхнего регистра"
#   validation {
#     condition     = var.uppercase_string == lower(var.uppercase_string)
#     error_message = "String must not contain uppercase characters."
#   }
# }

# variable "in_the_end_there_can_be_only_one" {
#     description="Who is better Connor or Duncan?"
#     type = object({
#         Dunkan = optional(bool)
#         Connor = optional(bool)
#     })

#     default = {
#         Dunkan = true
#         Connor = true
#     }

#     validation {
#         error_message = "There can be only one MacLeod"
#         condition = (var.in_the_end_there_can_be_only_one.Dunkan != var.in_the_end_there_can_be_only_one.Connor)
#     }
# }

##for excercise 6

variable "common_metadata" {
  type = map(object({
    ssh-user = string
    ssh_root_key = string
    serial-port-enable = number
  }))
  default = {
    metadata = {
      ssh-user = "ubuntu"
      ssh_root_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDOsBLemvv77xK6KbLRwOhjLN3co4AN0WldDcm3olPmc svetarom@NB-MSK-1095"
      serial-port-enable = 1
    }
  }
  description = "common metadata for VMs"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network & subnet name"
}

variable "vms_image" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "image for VM"
}

variable "resources" {
  type = map(object({
    cores         = number
    memory        = number
    core_fraction = number
  })) 
  default = {
    vm_web = {
      cores         = 2
      memory        = 1
      core_fraction = 20
    }
  }
  description = "resources for VM"
    
}

# for web VM
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vm_web_name" {
  type        = string
  default     = "netology-develop-platform-web"
  description = "name for VM web"
}

variable "vm_web_platform_type" {
  type        = string
  default     = "standard-v3"
  description = "platform type for VM web"
}

variable "vm_web_preemptible" {
  type        = bool
  default     = true
  description = "use preemptible instance or not for VM web"
}

variable "vm_web_nat" {
  type        = bool
  default     = true
  description = "use NAT for VM web or not"
}
