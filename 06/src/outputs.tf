output "vms_info" {
  value       = [
    {
      role    = "web"
      vm_name = yandex_compute_instance.vm_web.name
      vm_id   = yandex_compute_instance.vm_web.fqdn
      vm_ip   = yandex_compute_instance.vm_web.network_interface.0.nat_ip_address
    },
    {
      role    = "db"
      vm_name = yandex_mdb_mysql_cluster.my_cluster.name
      vm_fqdn = yandex_mdb_mysql_cluster.my_cluster.host[0].fqdn
    },
    {
      resource_id = yandex_container_registry.default.id
    }
  ]
  description = "info outputs for VMs"
}