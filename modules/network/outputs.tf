output "sriov_network_id" {
  description = "ID of the SR-IOV network"
  value       = openstack_networking_network_v2.sriov_network.id
}

output "sriov_subnet_id" {
  description = "ID of the SR-IOV subnet"
  value       = openstack_networking_subnet_v2.sriov_subnet.id
}

output "sriov_port_ids" {
  description = "IDs of SR-IOV ports"
  value       = openstack_networking_port_v2.sriov_ports[*].id
}
