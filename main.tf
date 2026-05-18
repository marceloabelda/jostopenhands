terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.73"
    }
  }
  required_version = ">= 1.5"
}

provider "proxmox" {
  endpoint  = var.proxmox_url
  api_token = "${var.proxmox_token_id}=${var.proxmox_token_secret}"
  insecure  = var.proxmox_insecure
}

resource "proxmox_virtual_environment_vm" "openhands" {
  name      = var.vm_name
  node_name = var.proxmox_node
  vm_id     = var.vm_id

  clone {
    vm_id = var.template_vm_id
    full  = true
  }

  cpu {
    cores = var.cpu_cores
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = var.memory_mb
  }

  disk {
    datastore_id = var.datastore_id
    size         = var.disk_size_gb
    interface    = "scsi0"
    iothread     = true
    discard      = "on"
  }

  network_device {
    bridge = var.network_bridge
    model  = "virtio"
  }

  initialization {
    ip_config {
      ipv4 {
        address = var.vm_ip != "" ? "${var.vm_ip}/${var.vm_cidr}" : "dhcp"
        gateway = var.vm_ip != "" ? var.vm_gateway : null
      }
    }

    user_account {
      username = var.vm_user
      password = var.vm_password
      keys     = var.ssh_public_keys
    }

    dns {
      servers = var.dns_servers
    }
  }

  operating_system {
    type = "l26"
  }
}

resource "null_resource" "install_openhands" {
  depends_on = [proxmox_virtual_environment_vm.openhands]

  connection {
    type        = "ssh"
    host        = var.vm_ip != "" ? var.vm_ip : proxmox_virtual_environment_vm.openhands.ipv4_addresses[1][0]
    user        = var.vm_user
    private_key = file(var.ssh_private_key_path)
    timeout     = "10m"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo apt-get update -qq",
      "sudo apt-get install -y docker.io docker-compose-plugin",
      "sudo systemctl enable --now docker",
      "sudo usermod -aG docker ${var.vm_user}",
      "mkdir -p /opt/openhands",
    ]
  }

  provisioner "file" {
    content     = templatefile("${path.module}/templates/docker-compose.yml.tpl", {
      openhands_version = var.openhands_version
      workspace_dir     = var.workspace_dir
      sandbox_runtime   = var.sandbox_runtime
    })
    destination = "/opt/openhands/docker-compose.yml"
  }

  provisioner "remote-exec" {
    inline = [
      "cd /opt/openhands && sudo docker compose pull",
      "cd /opt/openhands && sudo docker compose up -d",
      "echo 'OpenHands running at http://${var.vm_ip != "" ? var.vm_ip : "$(hostname -I | awk \"{print \\$1}\")"}:3000'",
    ]
  }
}
