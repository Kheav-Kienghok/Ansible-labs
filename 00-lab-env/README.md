# 00 - Lab environment

Three throw-away Ubuntu 24.04 containers act as your "servers":

| Host | SSH port | HTTP port |
|------|----------|-----------|
| web1 | 2221     | 8081      |
| web2 | 2222     | 8082      |
| db1  | 2223     | -         |

User: `ansible` (passwordless sudo, key auth). The key is generated in `keys/`.

## Requirements
- Docker + Docker Compose
- Ansible on your machine (WSL/Linux): `pip install ansible` or `sudo apt install ansible`

## Start
```bash
./setup.sh
cd ../01-inventory
ansible all -m ping      # expect 3x SUCCESS
```

## Reset everything (fresh servers)
```bash
docker compose down && docker compose up -d
```
Containers are disposable: if a lab breaks a node, reset it and run the playbook again -
that is exactly how you prove a playbook works from scratch.

## Using your own VMs instead
Edit `inventory.ini` in each lab: change `ansible_host`, `ansible_user`, key path.
