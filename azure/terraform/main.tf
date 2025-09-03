# Resource group and Kali VM definition

resource "azurerm_resource_group" "rg" {
  name     = "${var.project_name}-rg"
  location = var.location
}

# Linux VM
resource "azurerm_linux_virtual_machine" "kali" {
  name                = "${var.project_name}-vm"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  size                = var.vm_size
  admin_username      = var.admin_username
  network_interface_ids = [azurerm_network_interface.nic.id]
  disable_password_authentication = true

  # Parse URN into components
  source_image_reference {
    publisher = split(":", var.kali_image_urn)[0]
    offer     = split(":", var.kali_image_urn)[1]
    sku       = split(":", var.kali_image_urn)[2]
    version   = split(":", var.kali_image_urn)[3]
  }

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.ssh_public_key_path)
  }

  # Pass cloud-init
  custom_data = filebase64("${path.module}/../../cloud-init/kali-cloud-init.yaml")

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
    name                 = "${var.project_name}-osdisk"
  }

  boot_diagnostics {}
}
