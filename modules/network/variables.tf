variable "sriov_network_name" {
  description = "SR-IOV provider network name"
  type        = string
}

variable "sriov_vlan_id" {
  description = "VLAN ID for SR-IOV network"
  type        = number
}

variable "sriov_cidr" {
  description = "CIDR for SR-IOV network"
  type        = string
}

variable "instance_count" {
  description = "Number of SR-IOV instances"
  type        = number
}
