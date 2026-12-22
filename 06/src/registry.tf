resource "yandex_iam_service_account" "vm_sa" {
  name      = var.service_account_name
  folder_id = var.folder_id
}

# Роль позволяет как загружать (push), так и скачивать (pull) образы
resource "yandex_resourcemanager_folder_iam_member" "pusher" {
  folder_id = var.folder_id
  role      = "container-registry.images.pusher"
  member    = "serviceAccount:${yandex_iam_service_account.vm_sa.id}"
}


resource "yandex_container_registry" "default" {
  name      = var.registry_name
  folder_id = var.folder_id
}