output "ansible_inventory_file" {
  value = <<EOF
[all]
${join("\n", [for i in range(1) : "server-${i + 1} ansible_host=${openstack_networking_floatingip_v2.floatingip[i].address} ansible_user=ubuntu"])}
[nexus]
server-1
[runner]
server-2
[app]
server-3
  EOF
}