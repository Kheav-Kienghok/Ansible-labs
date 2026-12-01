# Ansible labs (course sections 5-14)

Hands-on labs, one per course topic. Each lab = `README.md` (concept, steps, tasks,
questions) + `solution/` (try your own first!).

| Lab | Course section | Topic |
|-----|----------------|-------|
| 00-lab-env | - | 3 Docker "servers" (web1, web2, db1) |
| 01-inventory | 5 | Inventory, groups, patterns, ad-hoc |
| 02-playbook | 6 | First playbook, idempotence, tags |
| 03-config-changes | 7 | lineinfile, copy, blockinfile, --diff |
| 04-handlers | 8 | notify, handlers, flush_handlers |
| 05-variables | 9 | vars, group_vars/host_vars, facts, register |
| 06-conditionals | 10 | when, stat, registered results |
| 07-loops | 11 | loop, dict2items, until/retries |
| 08-error-handling | 12 | ignore_errors, failed_when, block/rescue/always |
| 09-roles | 13 | roles layout, defaults, meta |
| 10-ansible-galaxy | 14 | collections, roles, requirements.yml |

## Quick start
```bash
cd 00-lab-env && ./setup.sh
cd ../01-inventory && ansible all -m ping
```
Work in order. After every lab: run twice (second run must show `changed=0`).
