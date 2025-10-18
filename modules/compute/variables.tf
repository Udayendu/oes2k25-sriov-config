variable "instance_count" {
  description = "Number of instances to create"
  type        = number
}

variable "key_pair_name" {
  description = "SSH key pair name"
  type        = string
}

variable "image_id" {
  description = "Image ID for instances"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for instances"
  type        = string
}

variable "sriov_network_id" {
  description = "SR-IOV network ID"
  type        = string
}

variable "sriov_subnet_id" {
  description = "SR-IOV subnet ID"
  type        = string
}

variable "sriov_port_ids" {
  description = "SR-IOV port IDs"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID"
  type        = string
}
