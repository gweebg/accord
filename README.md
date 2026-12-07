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
