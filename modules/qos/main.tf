# QoS Policy for SR-IOV
resource "openstack_networking_qos_policy_v2" "sriov_policy" {
  name        = "sriov-qos-policy"
  description = "QoS policy for SR-IOV networks"
  shared      = true
}

# Bandwidth Limit Rule
resource "openstack_networking_qos_bandwidth_limit_rule_v2" "sriov_bandwidth" {
  qos_policy_id = openstack_networking_qos_policy_v2.sriov_policy.id
  max_kbps      = 10000000  # 10 Gbps
  max_burst_kbps = 11000000 # 10% burst
  direction     = "egress"
}
