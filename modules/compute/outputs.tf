output "instance_ids" {
  description = "IDs of SR-IOV instances"
  value       = openstack_compute_instance_v2.sriov_instances[*].id
}

output "instance_ips" {
  description = "IP addresses of SR-IOV instances"
  value       = openstack_compute_instance_v2.sriov_instances[*].access_ip_v4
}

output "instance_names" {
  description = "Names of SR-IOV instances"
  value       = openstack_compute_instance_v2.sriov_instances[*].name
}

output "ssh_commands" {
  description = "SSH commands to connect to instances"
  value = [for instance in openstack_compute_instance_v2.sriov_instances : 
    "ssh ubuntu@${instance.access_ip_v4}"
  ]
}
