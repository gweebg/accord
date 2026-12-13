![accord-banner](https://static.wikia.nocookie.net/nier/images/e/e3/Accord_Rein.png/revision/latest?cb=20260608005747)

# Accord 

In the NieR universe, Accord is an android that serves as a recorder of world events. One of Accord's lines on the YoRHa Ver.1.3a/aa stage play is:

> To have the same ending... We are not so foolish to have it repeat again.

Which is why I chose it as the name for my home-lab's monitoring stack.

## What is it?

This is my self-hosted monitoring stack, deployed with Terraform + Ansible with Docker containers to PVE. The stack currently includes:
- [Zabbix](https://www.zabbix.com/) - Monitors stuff
- [Nebula Sync](https://github.com/lovelaze/nebula-sync) - Synchronizes configs between HA-backed services I have hosted
- [Traefik](https://traefik.io/traefik) - Reverse proxy for Zabbix

## Terraform

The configurations lives under [`terraform/`](https://github.com/gweebg/accord/tree/main/terraform) and it provisions a new virtual machine on any PVE node, by using an already existing `cloud-init` template.

For the PVE Terraform provider ([`bpg/proxmox`](https://registry.terraform.io/providers/bpg/proxmox/latest/docs)) to work, `.env.example` sets two mandatory environmental variables ([see more](https://registry.terraform.io/providers/bpg/proxmox/latest/docs#environment-variables-summary)):
- `PROXMOX_VE_ENDPOINT` - The Proxmox API endpoint;
- `PROXMOX_VE_API_TOKEN` - The API token needed to authenticate and authorize the requests.

By default, the configuration uses S3 as its backend, so extra configuration is needed. Ensure that an S3 bucket exists, preferably with versioning active and that you have the `awscli` configured with a profile that is allowed to perform:
- `s3:ListBucket`
- `s3:GetObject`
- `s3:PutObject`
- `s3:DeleteObject`

After that, edit `backend.tf` with the correct values and, optionally, set `AWS_PROFILE` on the `.env`.
