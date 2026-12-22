data "template_file" "cloud_init" {
  template = file("${path.module}/cloud-init.yml")
  vars = {
    ssh_public_key = file("${path.module}/id_ed25519.pub")
  }
}

resource "local_file" "vars_all_ansible" {
  content = templatefile("${path.module}/vars_ansible.tftpl", {
    registry_id = yandex_container_registry.default.id
    web_host_ip = yandex_compute_instance.vm_web.network_interface[0].nat_ip_address
    web_user    = var.metadata.metadata["ssh-user"]
    web_ssh_key = var.ssh_private_key
  })
  filename = "${path.module}/playbook/group_vars/all/vars.yml"
}

resource "local_file" "hosts_templatefile" {
  content = templatefile("${path.module}/env.tftpl",{
  db_env = local.db_env})
  filename = "${path.module}/playbook/web/.env"
}