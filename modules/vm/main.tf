resource "openstack_compute_instance_v2" "this" {
  name              = var.name
  flavor_name       = var.flavor_name
  image_id          = var.image_id
  key_pair          = var.key_pair
  availability_zone = var.availability_zone
  user_data         = var.user_data != "" ? var.user_data : null
  metadata          = var.metadata

  security_groups = [var.security_group_id]

  network {
    uuid = var.network_id
  }
}
