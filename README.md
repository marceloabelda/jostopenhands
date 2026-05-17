# jostopenhands

Terraform para desplegar [OpenHands](https://github.com/All-Hands-AI/OpenHands) en una VM de Proxmox usando cloud-init.

## Requisitos

- Proxmox VE 7+
- Template de Ubuntu 22.04/24.04 con cloud-init (ver abajo)
- Terraform >= 1.5
- SSH key pair

## Uso rápido

```bash
cp terraform.tfvars.example terraform.tfvars
# editar terraform.tfvars con tus valores

terraform init
terraform plan
terraform apply
```

Al finalizar, `terraform output openhands_url` te da la URL.

## Crear el template cloud-init en Proxmox

```bash
# En el nodo Proxmox
wget https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img

qm create 9000 --name ubuntu-2404-template --memory 2048 --cores 2 --net0 virtio,bridge=vmbr0
qm importdisk 9000 noble-server-cloudimg-amd64.img local-lvm
qm set 9000 --scsihw virtio-scsi-pci --scsi0 local-lvm:vm-9000-disk-0
qm set 9000 --ide2 local-lvm:cloudinit
qm set 9000 --boot c --bootdisk scsi0
qm set 9000 --serial0 socket --vga serial0
qm set 9000 --agent enabled=1
qm template 9000
```

## Variables principales

| Variable | Descripción | Default |
|---|---|---|
| `proxmox_url` | URL API de Proxmox | — |
| `proxmox_node` | Nodo Proxmox | `pve` |
| `template_vm_id` | ID del template cloud-init | — |
| `vm_ip` | IP estática (vacío = DHCP) | `""` |
| `cpu_cores` | Núcleos CPU | `4` |
| `memory_mb` | RAM en MB | `8192` |
| `openhands_version` | Tag de imagen Docker | `latest` |

Ver `variables.tf` para la lista completa.
