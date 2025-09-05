data "openstack_images_image_v2" "ubuntu" {
  name        = "Ubuntu 24.04 LTS 64-bit"
  most_recent = true
  visibility  = "public"

  properties = {
    key = "value"
  }
}

#resource "openstack_compute_keypair_v2" "keypair" {
#  name       = var.keypair_name
#  public_key = file(var.public_key_path)
#  user_id    = var.user_id
#  lifecycle {
#    prevent_destroy = true
#  }
#}

data "openstack_compute_keypair_v2" "keypair" {
  name = var.keypair_name
}

resource "openstack_compute_instance_v2" "vm" {
  count             = var.vm_count
  name              = "${var.vm_name}-${count.index + 1}"
  image_id          = data.openstack_images_image_v2.ubuntu.id
  flavor_id         = var.vm_flavor_id
  key_pair          = data.openstack_compute_keypair_v2.keypair.name #data.
  availability_zone = var.availability_zone
  network {
    port = openstack_networking_port_v2.port[count.index].id
  }
#  connection {
#    user        = "ubuntu"
#    private_key = "publickey"
#  }
  lifecycle {
    ignore_changes = [image_id]
  }
  vendor_options {
    ignore_resize_confirmation = true
  }
}

resource "openstack_networking_floatingip_v2" "floatingip" {
  count = var.vm_count
  pool  = var.floating_pool
}

resource "openstack_networking_floatingip_associate_v2" "association" {
  count       = var.vm_count
  port_id     = openstack_networking_port_v2.port[count.index].id
  floating_ip = openstack_networking_floatingip_v2.floatingip[count.index].address
}



