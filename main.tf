# Configure OpenStack Provider
provider "openstack" {
  user_name   = var.os_username
  tenant_name = var.os_project_name
  password    = var.os_password
  auth_url    = var.os_auth_url
  region      = var.os_region
}

# SSH Key Pair
resource "openstack_compute_keypair_v2" "sriov_keypair" {
  name       = var.key_pair_name
  public_key = file(var.ssh_public_key_path)
}

# Data Sources
data "openstack_images_image_v2" "ubuntu" {
  name        = "ubuntu-24.04-lts-sriov"
  most_recent = true
  visibility  = "public"
}

data "openstack_compute_availability_zones_v2" "zones" {}

# Network Module
module "sriov_network" {
  source = "./modules/network"

  sriov_network_name = var.sriov_network_name
  sriov_vlan_id      = var.sriov_vlan_id
  sriov_cidr         = var.sriov_cidr
  instance_count     = var.instance_count
}

# Security Module
module "sriov_security" {
  source = "./modules/security"
}

# QoS Module
module "sriov_qos" {
  source = "./modules/qos"
}

# Compute Module
module "sriov_compute" {
  source = "./modules/compute"

  instance_count        = var.instance_count
  key_pair_name         = openstack_compute_keypair_v2.sriov_keypair.name
  image_id              = data.openstack_images_image_v2.ubuntu.id
  availability_zone     = data.openstack_compute_availability_zones_v2.zones.names[0]
  sriov_network_id      = module.sriov_network.sriov_network_id
  sriov_subnet_id       = module.sriov_network.sriov_subnet_id
  sriov_port_ids        = module.sriov_network.sriov_port_ids
  security_group_id     = module.sriov_security.sriov_secgroup_id
}
