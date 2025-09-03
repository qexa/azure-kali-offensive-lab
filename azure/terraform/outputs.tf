output "kali_vm_name" {
  description = "VM name"
  value       = azurerm_linux_virtual_machine.kali.name
}

output "kali_vm_private_ip" {
  description = "Private IP"
  value       = azurerm_network_interface.nic.private_ip_address
}

output "kali_vm_public_ip" {
  description = "Public IP (if created)"
  value       = var.create_public_ip ? azurerm_public_ip.pip[0].ip_address : null
}
