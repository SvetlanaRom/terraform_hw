# Deploy web app

Playbook deploy web app which show your public ip

## Playbook

- Copy source code and Dockerfile to the VM for web app
- Build and save docker image to yandex regisry with unique tag. Env is generated automatically by terraform.
- Create and start docker compose project

## Roles
no roles

## Requirements

- **Ansible**  2.15+

## Settings and parameters

### Inventory (`inventory/test.yml`)

Contains only one host. Vars for it are genereted by terraform.

### Main variables (`group_vars/all/vars.yml`)
Vars are genereted by terraform.

| Vars | Description |
| --- | --- |
| `web_user` | user to connect to VM |
| `web_host_ip` | ip for VM |
| `registry_id` | id yandex container registry |
| `web_ssh_key` | path to ssh private key |

## Tags

no tags

## Launch

Terraform launch ansible automatically.  

Mannual launch
```bash
ansible-playbook site.yml -i inventory/test.yml
```

## Check

To chech it use curl http://{{web_host_ip}}:8090
