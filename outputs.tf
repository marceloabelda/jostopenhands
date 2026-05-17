output "vm_id" {
  description = "Proxmox VM ID"
  value       = proxmox_virtual_environment_vm.openhands.vm_id
}

output "vm_ip" {
  description = "IP address of the OpenHands VM"
  value       = var.vm_ip != "" ? var.vm_ip : proxmox_virtual_environment_vm.openhands.ipv4_addresses[1][0]
}

output "openhands_url" {
  description = "URL to access OpenHands"
  value       = "http://${var.vm_ip != "" ? var.vm_ip : proxmox_virtual_environment_vm.openhands.ipv4_addresses[1][0]}:3000"
}
