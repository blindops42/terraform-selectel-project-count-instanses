resource "openstack_networking_network_v2" "network_1" {  # Без _1?
  name = var.network_name
  #admin_state_up = "true" # забыл что это
}

resource "openstack_networking_subnet_v2" "subnet_1" {
  name       = var.subnet_name
  network_id = openstack_networking_network_v2.network_1.id
  cidr       = var.subnet_cidr
}

data "openstack_networking_network_v2" "external_network_1" {
  external = true
}

resource "openstack_networking_router_v2" "router_1" {
  name                = var.router_name
  external_network_id = data.openstack_networking_network_v2.external_network_1.id
}

resource "openstack_networking_router_interface_v2" "router_interface_1" {
  router_id = openstack_networking_router_v2.router_1.id
  subnet_id = openstack_networking_subnet_v2.subnet_1.id
}

resource "openstack_networking_port_v2" "port" {
  name       = var.port_name
  count      = var.vm_count
  network_id = openstack_networking_network_v2.network_1.id

  fixed_ip {
    subnet_id = openstack_networking_subnet_v2.subnet_1.id
  }
}