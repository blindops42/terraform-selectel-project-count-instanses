terraform {
  required_providers {
    selectel = {
      source  = "registry.terraform.io/selectel/selectel"
      version = "~> 6.0"
    }
    openstack = {
      source  = "registry.terraform.io/terraform-provider-openstack/openstack"
      version = "2.1.0"
    }
  }
}

provider "selectel" {
  domain_name = "410800"
  username    = "admin"
  password    = "RDEKN}&*`3+aoo)b/mI1"
  auth_url    = "https://cloud.api.selcloud.ru/identity/v3/"
  auth_region = "ru-3"
}

provider "openstack" {
  auth_url    = "https://cloud.api.selcloud.ru/identity/v3/"
  domain_name = "410800"
  tenant_id   = "0d2847a499dd4b00981335477c5873e7" #selectel_vpc_project_v2.project_1.id
  user_name   = "admin" #selectel_iam_serviceuser_v1.serviceuser_1.name 
  password    = "RDEKN}&*`3+aoo)b/mI1" #selectel_iam_serviceuser_v1.serviceuser_1.password
  region      = "ru-3"

}

