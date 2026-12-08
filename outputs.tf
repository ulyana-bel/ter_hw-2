
output "vms_info" {
  description = "Instance name, external IP and FQDN for all VMs"
  value = tomap({
    web = {
      instance_name = tostring(yandex_compute_instance.platform.name)
      external_ip   = tostring(yandex_compute_instance.platform.network_interface[0].nat_ip_address)
      fqdn          = tostring(yandex_compute_instance.platform.fqdn)
    }
    db = {
      instance_name = tostring(yandex_compute_instance.platform_db.name)
      external_ip   = tostring(yandex_compute_instance.platform_db.network_interface[0].nat_ip_address)
      fqdn          = tostring(yandex_compute_instance.platform_db.fqdn)
    }
  })
}
