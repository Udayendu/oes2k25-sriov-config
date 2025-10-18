# SR-IOV Security Group
resource "openstack_networking_secgroup_v2" "sriov_secgroup" {
  name        = "sriov-security-group"
  description = "Security group for SR-IOV instances"
}

# SSH Rule
resource "openstack_networking_secgroup_rule_v2" "sriov_ssh" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sriov_secgroup.id
}

# ICMP Rule
resource "openstack_networking_secgroup_rule_v2" "sriov_icmp" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "icmp"
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sriov_secgroup.id
}

# Custom Application Ports
resource "openstack_networking_secgroup_rule_v2" "sriov_custom" {
  for_each = toset(["8080", "8443", "9090"])
  
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = each.value
  port_range_max    = each.value
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sriov_secgroup.id
}
