output "ansible_inventory_file" {
  value = ${join("\n", [for i in range(1) : "server-${i + 1} ansible_host=${openstack_networking_floatingip_v2.floatingip[i].address} ansible_user=ubuntu"])}
}