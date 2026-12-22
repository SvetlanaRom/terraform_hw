resource "yandex_compute_instance" "vm_web" {
  name = var.vm_data["vm_web"]["name"]
  platform_id = var.vm_platform_type
  resources {
    cores         = var.vm_data["vm_web"]["cores"]
    memory        = var.vm_data["vm_web"]["memory"]
    core_fraction = var.vm_data["vm_web"]["core_fraction"]
  }
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
    }
  }
  scheduling_policy {
    preemptible = var.vm_preemptible
  }
  network_interface {
    subnet_id = yandex_vpc_subnet.web.id 
    nat       = var.vm_data["vm_web"]["nat"]
    security_group_ids = [yandex_vpc_security_group.web.id]
  }

  service_account_id = yandex_iam_service_account.vm_sa.id
  
  metadata = {
    serial-port-enable = var.metadata.metadata["serial-port-enable"]
    ssh-keys           = "${var.metadata.metadata["ssh-user"]}:${local.ssh_key}"
    user-data          = data.template_file.cloud_init.rendered
  }
}
