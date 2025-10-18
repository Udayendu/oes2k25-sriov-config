# SR-IOV Flavors
resource "openstack_compute_flavor_v2" "sriov_small" {
  name      = "sriov.small"
  ram       = 4096
  vcpus     = 2
  disk      = 20
  is_public = true

  extra_specs = {
    "hw:vif_model"          = "virtio"
    "pci_passthrough:alias" = "sriov-nic:1"
    "hw:mem_page_size"      = "large"
  }
}

resource "openstack_compute_flavor_v2" "sriov_large" {
  name      = "sriov.large"
  ram       = 8192
  vcpus     = 4
  disk      = 40
  is_public = true

  extra_specs = {
    "hw:cpu_policy"               = "dedicated",
    "pci_passthrough:alias"       = "sriov2:2",
    "hw:pci_numa_affinity_policy" = "preferred"
  }
}

# Performance Server Group
resource "openstack_compute_servergroup_v2" "performance_group" {
  name     = "sriov-performance-group"
  policies = ["soft-anti-affinity"]
}

# SR-IOV Instances
resource "openstack_compute_instance_v2" "sriov_instances" {
  count = var.instance_count

  name              = "sriov-vm-${count.index + 1}"
  flavor_id         = count.index == 0 ? openstack_compute_flavor_v2.sriov_large.id : openstack_compute_flavor_v2.sriov_small.id
  key_pair          = var.key_pair_name
  availability_zone = var.availability_zone
  config_drive      = true

  network {
    port = var.sriov_port_ids[count.index]
  }

  block_device {
    uuid                  = var.image_id
    source_type           = "image"
    destination_type      = "volume"
    volume_size           = count.index == 0 ? 40 : 20
    boot_index            = 0
    delete_on_termination = true
  }

  scheduler_hints {
    group = openstack_compute_servergroup_v2.performance_group.id
  }

  depends_on = [openstack_compute_flavor_v2.sriov_small, openstack_compute_flavor_v2.sriov_large]
}
