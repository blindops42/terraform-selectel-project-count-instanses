output "selectel_ansible_inventory" {
  value = join("\n", [
    for idx, fip in openstack_networking_floatingip_v2.floatingip :
    "selectel-${idx + 1} ansible_host=${fip.address} ansible_user=root"
  ])
}