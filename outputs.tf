output "vm_names" {
  description = "Names of all created VMs."
  value       = [for vm in module.vms : vm.name]
}

output "vm_ips" {
  description = "Fixed IP addresses of all created VMs."
  value       = [for vm in module.vms : vm.ip_address]
}

output "vm_ids" {
  description = "OpenStack instance IDs."
  value       = [for vm in module.vms : vm.id]
}

output "security_group_id" {
  description = "ID of the shared security group."
  value       = openstack_networking_secgroup_v2.vm_sg.id
}
