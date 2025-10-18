output "sriov_secgroup_id" {
  description = "ID of the SR-IOV security group"
  value       = openstack_networking_secgroup_v2.sriov_secgroup.id
}
