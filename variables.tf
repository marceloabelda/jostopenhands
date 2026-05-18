variable "proxmox_url" {
  description = "URL of the Proxmox API, e.g. https://192.168.1.10:8006/"
  type        = string
}

variable "proxmox_token_id" {
  description = "Proxmox API token ID, e.g. terraform@pve!terraform"
  type        = string
}

variable "proxmox_token_secret" {
  description = "Proxmox API token secret (UUID)"
  type        = string
  sensitive   = true
}

variable "proxmox_insecure" {
  description = "Skip TLS verification (self-signed certs)"
  type        = bool
  default     = true
}

variable "proxmox_node" {
  description = "Proxmox node name where the VM will be created"
  type        = string
  default     = "pve"
}

# VM base config
variable "vm_name" {
  description = "Name for the VM"
  type        = string
  default     = "openhands"
}

variable "vm_id" {
  description = "VM ID (0 = auto-assign)"
  type        = number
  default     = 0
}

variable "template_vm_id" {
  description = "VM ID of the cloud-init template to clone from"
  type        = number
}

variable "cpu_cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 4
}

variable "memory_mb" {
  description = "RAM in MB"
  type        = number
  default     = 8192
}

variable "disk_size_gb" {
  description = "Disk size in GB"
  type        = number
  default     = 40
}

variable "datastore_id" {
  description = "Proxmox datastore ID for the disk"
  type        = string
  default     = "local-lvm"
}

variable "network_bridge" {
  description = "Proxmox network bridge"
  type        = string
  default     = "vmbr0"
}

# Networking
variable "vm_ip" {
  description = "Static IP for the VM. Leave empty for DHCP."
  type        = string
  default     = ""
}

variable "vm_cidr" {
  description = "Network prefix length, e.g. 24"
  type        = string
  default     = "24"
}

variable "vm_gateway" {
  description = "Default gateway for the VM"
  type        = string
  default     = ""
}

variable "dns_servers" {
  description = "DNS servers for the VM"
  type        = list(string)
  default     = ["1.1.1.1", "8.8.8.8"]
}

# SSH / user
variable "vm_user" {
  description = "Linux user created via cloud-init"
  type        = string
  default     = "ubuntu"
}

variable "vm_password" {
  description = "Password for the cloud-init user"
  type        = string
  sensitive   = true
  default     = ""
}

variable "ssh_public_keys" {
  description = "List of SSH public keys to authorize for vm_user"
  type        = list(string)
  default     = []
}

variable "ssh_private_key_path" {
  description = "Local path to the private key for provisioning"
  type        = string
  default     = "~/.ssh/id_rsa"
}

# OpenHands
variable "openhands_version" {
  description = "OpenHands Docker image tag"
  type        = string
  default     = "latest"
}

variable "workspace_dir" {
  description = "Host path mounted as the workspace inside OpenHands"
  type        = string
  default     = "/opt/openhands/workspace"
}

variable "sandbox_runtime" {
  description = "Sandbox runtime: docker or local"
  type        = string
  default     = "docker"
}
