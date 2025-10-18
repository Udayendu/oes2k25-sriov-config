# OpenStack Authentication
variable "os_username" {
  description = "OpenStack username"
  type        = string
}

variable "os_password" {
  description = "OpenStack password"
  type        = string
  sensitive   = true
}

variable "os_auth_url" {
  description = "OpenStack auth URL"
  type        = string
}

variable "os_region" {
  description = "OpenStack region"
  type        = string
  default     = "RegionOne"
}

variable "os_project_name" {
  description = "OpenStack project name"
  type        = string
}

# SR-IOV Configuration
variable "sriov_network_name" {
  description = "SR-IOV provider network name"
  type        = string
  default     = "sriov-net-1"
}

variable "sriov_vlan_id" {
  description = "VLAN ID for SR-IOV network"
  type        = number
  default     = 101
}

variable "sriov_cidr" {
  description = "CIDR for SR-IOV network"
  type        = string
  default     = "192.168.101.0/24"
}

# Instance Configuration
variable "instance_count" {
  description = "Number of SR-IOV instances to create"
  type        = number
  default     = 1
}

variable "key_pair_name" {
  description = "SSH key pair name"
  type        = string
  default     = "sriov-keypair"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
