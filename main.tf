
#data "openstack_images_image_v2" "ubuntu" {
#  name        = "Ubuntu 24.04 LTS 64-bit"
#  most_recent = true
#  visibility  = "public"
#
#  properties = {
#    key = "value"
#  }
#}




resource "openstack_compute_keypair_v2" "deusops" {
  name       = "deusops"
  public_key = file("~/.ssh/deusops.pub")
  user_id    = "452a1d7e3caf4946bf647b28b21d07cf"
}

resource "openstack_compute_instance_v2" "server" {
  name              = "server"
  count      = 1
  image_id          = "64693a28-e7bf-4056-a11f-ea1d394d01a4" #data.openstack_images_image_v2.ubuntu.id
  flavor_id         = "1312"
  key_pair          = openstack_compute_keypair_v2.deusops.name # "deusops"
  availability_zone = "ru-3b"

  network {
    port = openstack_networking_port_v2.port[count.index].id
  }

  lifecycle {
    ignore_changes = [image_id]
  }
# Аргумент ignore_changes позволяет игнорировать изменение атрибута id для образа, используемого для создания виртуальной машины.
# В сервисе VPC большинство публичных образов обновляется автоматически раз в неделю и при этом их id также меняется.
# Это обусловлено особенностями работы компонента OpenStack — Glance, в котором образы считаются неизменяемыми сущностями.
  vendor_options {
    ignore_resize_confirmation = true
  }
# Аргумент ignore_resize_confirmation нужен для успешного изменения размера локального диска, ядер или памяти сервера. Такие изменения производятся через компонент OpenStack Nova при помощи запроса resize.
# По умолчанию Nova после запроса resize переводит сервер в статус verify_resize и ждет от пользователя дополнительного подтверждения. Однако это поведение можно изменить так, чтобы Nova не дожидалась от пользователя дополнительных действий.
# Указанный аргумент позволяет Terraform не дожидаться статуса verify_resize для сервера и быть готовым к тому, что сервер окажется в активном статусе после изменения его параметров.

}

resource "openstack_networking_floatingip_v2" "floatingip" {
  count = 1
  pool  = "external-network"
}

resource "openstack_networking_floatingip_associate_v2" "association" {
  count       = 1
  port_id     = openstack_networking_port_v2.port[count.index].id
  floating_ip = openstack_networking_floatingip_v2.floatingip[count.index].address
}



