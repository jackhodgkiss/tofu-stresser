output "id" {
  value = openstack_compute_instance_v2.this.id
}

output "name" {
  value = openstack_compute_instance_v2.this.name
}

output "ip_address" {
  value = openstack_compute_instance_v2.this.access_ip_v4
}
