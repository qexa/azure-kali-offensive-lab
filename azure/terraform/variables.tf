variable "project_name" {
  description = "Prefix for all resources"
  type        = string
  default     = "kali-lab"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}

variable "my_ip_cidr" {
  description = "Your public IP in CIDR format (e.g. 1.2.3.4/32) for SSH allowlist"
  type        = string
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "kaliadmin"
}

variable "ssh_public_key_path" {
  description = "Path to your SSH public key"
  type        = string
  default     = "~/.ssh/kali-lab-key.pub"
}

variable "kali_image_urn" {
  description = "URN of the Kali image (publisher:offer:sku:version)"
  type        = string
}

variable "vm_size" {
  description = "VM size"
  type        = string
  default     = "Standard_D2s_v5"
}

variable "create_public_ip" {
  description = "If true, create and associate a Public IP to the VM"
  type        = bool
  default     = false
}
