variable "ignore_resize_confirmation" {
  type    = bool
  default = true
}


# INSTANSES

variable "keypair_name" {
  type    = string
  default = "deusops"
}

variable "public_key_path" {
  type    = string
  default = "publickey"
}

variable "user_id" {
  type    = string
  default = "452a1d7e3caf4946bf647b28b21d07cf"
}

variable "vm_name" {
  type    = string
  default = "vm"
}

variable "vm_count" {
  type    = number
  default = 3
}

variable "vm_image_id" {
  type    = string
  default = "64693a28-e7bf-4056-a11f-ea1d394d01a4"
}

variable "vm_flavor_id" {
  type    = string
  default = "1312"
}

variable "availability_zone" {
  type    = string
  default = "ru-3b"
}


# NETWORK

variable "network_name" {
  type    = string
  default = "demo-network"
}

variable "subnet_name" {
  type    = string
  default = "demo-subnet"
}

variable "subnet_cidr" {
  type    = string
  default = "192.168.199.0/24"
}

variable "floating_pool" {
  type    = string
  default = "external-network"
}

variable "router_name" {
  type    = string
  default = "router"
}

variable "port_name" {
  type    = string
  default = "demo-port"
}



# PROVIDER
variable "domain_name" {
  type    = string
  default = "410800"
}

variable "tenant_id" {
  type    = string
  default = "0d2847a499dd4b00981335477c5873e7"
}

variable "user_name" {
  type    = string
  default = "admin"
}

variable "selectel_password" {
  type    = string
}

variable "region" {
  type    = string
  default = "ru-3"
}