resource "terraform_data" "run_ansible" {
  triggers_replace = [
    yandex_compute_instance.vm_web.network_interface[0].nat_ip_address,
    yandex_mdb_mysql_cluster.my_cluster.host[0].fqdn,
    filesha1("${path.module}/playbook/site.yml")
  ]

  depends_on = [
    local_file.vars_all_ansible,
    local_file.hosts_templatefile
  ]

  provisioner "local-exec" {
    working_dir = "${path.module}/playbook"
    command     = "ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i inventory/test.yml site.yml"
  }
}