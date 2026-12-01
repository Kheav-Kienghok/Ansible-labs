# 01 - Inventory (course section 5)

## Concept
The inventory is the list of machines Ansible manages, organised into **groups**.
`[lab:children]` makes a group of groups. Per-host connection info lives in
`ansible_host`, `ansible_port`, `ansible_user`...

## Goal
Read, query and extend an inventory, and use ad-hoc commands against hosts/groups.

## Do it
```bash
cd 01-inventory
ansible-inventory --graph              # tree of groups/hosts
ansible-inventory --list               # same, as JSON with all variables
ansible all -m ping                    # all 3 nodes
ansible web -m ping                    # only the web group
ansible db1 -m ping                    # one host
ansible 'web:db' -m ping               # union
ansible 'all:!db' -m ping              # everything except db
ansible all -m command -a "hostname"
ansible web -m setup -a "filter=ansible_distribution*"
ansible all --limit web1 -m ping
ansible all --list-hosts
```

## Your tasks (edit `inventory.ini`)
1. Add a new group `[app]` containing `web1` and `db1`. Check it with `--graph`.
2. Add a group variable: `[web:vars]` with `http_port=80`. Check with
   `ansible-inventory --host web1`.
3. Create `inventory.yml` (see `solution/inventory.yml`), then run
   `ansible-inventory -i inventory.yml --graph` and compare with the INI one.
4. Run a host pattern that matches only `web2` without typing its name
   (hint: `'web:&!web1'` or `'web[1:1]'`).

## Understand (answer without looking)
- What is the difference between `ansible_host` and the inventory name (`web1`)?
- What does `all` contain? What does `ungrouped` contain?
- What does `-i` do, and where does Ansible look when you don't pass it? (see `ansible.cfg`)
- INI vs YAML inventory: when would you prefer each?

## Solution
`solution/inventory.yml`, `solution/inventory-extended.ini`
