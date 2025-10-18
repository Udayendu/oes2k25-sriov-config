# SR-IOV Provider Network
resource "openstack_networking_network_v2" "sriov_network" {
  name           = var.sriov_network_name
  admin_state_up = true
  
  segments {
    physical_network = "physnet1"
    network_type     = "vlan"
    segmentation_id  = var.sriov_vlan_id
  }
  
  port_security_enabled = false
}

# SR-IOV Subnet
resource "openstack_networking_subnet_v2" "sriov_subnet" {
  name            = "${var.sriov_network_name}-subnet"
  network_id      = openstack_networking_network_v2.sriov_network.id
  cidr            = var.sriov_cidr
  ip_version      = 4
  gateway_ip      = cidrhost(var.sriov_cidr, 1)
  enable_dhcp     = true
  
  allocation_pools {
    start = cidrhost(var.sriov_cidr, 10)
    end   = cidrhost(var.sriov_cidr, 200)
  }
  
  dns_nameservers = ["8.8.8.8", "8.8.4.4"]
}

# SR-IOV Ports
resource "openstack_networking_port_v2" "sriov_ports" {
  count = var.instance_count
  
  name           = "sriov-port-${count.index + 1}"
  network_id     = openstack_networking_network_v2.sriov_network.id
  admin_state_up = true
  
  binding {
    vnic_type = "direct"
  }
  
  fixed_ip {
    subnet_id = openstack_networking_subnet_v2.sriov_subnet.id
  }
}
