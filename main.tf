terraform {
  required_version = ">= 1.6.0"

  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.0"
    }
  }
}

provider "openstack" {
  # Credentials are read from environment variables or clouds.yaml:
  #   OS_AUTH_URL, OS_PROJECT_NAME, OS_USERNAME, OS_PASSWORD, OS_REGION_NAME
  #   OS_USER_DOMAIN_NAME, OS_PROJECT_DOMAIN_NAME
}

# ---------- Shared resources ----------

data "openstack_images_image_v2" "vm_image" {
  name        = var.image_name
  most_recent = true
}

data "openstack_networking_network_v2" "network" {
  name = var.network_name
}

resource "openstack_compute_keypair_v2" "deploy_key" {
  name       = "${var.prefix}-key"
  public_key = var.ssh_public_key
}

# Optional: create a security group that allows SSH + ICMP
resource "openstack_networking_secgroup_v2" "vm_sg" {
  name        = "${var.prefix}-sg"
  description = "Security group for ${var.prefix} VMs"
}

resource "openstack_networking_secgroup_rule_v2" "ssh" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = var.allowed_ssh_cidr
  security_group_id = openstack_networking_secgroup_v2.vm_sg.id
}

resource "openstack_networking_secgroup_rule_v2" "icmp" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "icmp"
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.vm_sg.id
}

# ---------- VM instances ----------

module "vms" {
  source = "./modules/vm"

  count = var.vm_count

  name              = format("%s-%04d", var.prefix, count.index + 1)
  flavor_name       = var.flavor_name
  image_id          = data.openstack_images_image_v2.vm_image.id
  network_id        = data.openstack_networking_network_v2.network.id
  key_pair          = openstack_compute_keypair_v2.deploy_key.name
  security_group_id = openstack_networking_secgroup_v2.vm_sg.id
  availability_zone = element(var.availability_zones, count.index % length(var.availability_zones))
  user_data         = var.user_data
  metadata          = merge(var.metadata, { index = tostring(count.index) })
}
