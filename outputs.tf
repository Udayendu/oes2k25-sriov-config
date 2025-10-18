# Network Outputs
output "sriov_network_id" {
  description = "ID of the SR-IOV network"
  value       = module.sriov_network.sriov_network_id
}

output "sriov_subnet_id" {
  description = "ID of the SR-IOV subnet"
  value       = module.sriov_network.sriov_subnet_id
}

# Instance Outputs
output "sriov_instance_ips" {
  description = "IP addresses of SR-IOV instances"
  value       = module.sriov_compute.instance_ips
}

output "sriov_instance_ids" {
  description = "IDs of SR-IOV instances"
  value       = module.sriov_compute.instance_ids
}

output "sriov_instance_names" {
  description = "Names of SR-IOV instances"
  value       = module.sriov_compute.instance_names
}

# Port Outputs
output "sriov_port_ids" {
  description = "IDs of SR-IOV ports"
  value       = module.sriov_network.sriov_port_ids
}

# SSH Access
output "ssh_commands" {
  description = "SSH commands to connect to instances"
  value       = module.sriov_compute.ssh_commands
}

# Security Group
output "security_group_id" {
  description = "ID of the SR-IOV security group"
  value       = module.sriov_security.sriov_secgroup_id
}
