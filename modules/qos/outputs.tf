output "qos_policy_id" {
  description = "ID of the QoS policy"
  value       = openstack_networking_qos_policy_v2.sriov_policy.id
}
