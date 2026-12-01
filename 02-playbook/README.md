# 02 - Playbook (course section 6)

## Concept
A playbook is a YAML list of **plays**. A play = `hosts` + `tasks`. Each task calls a
**module** (apt, copy, service...) that is **idempotent**: run it twice, the second run
changes nothing (`changed=0`).

## Goal
Install nginx on the web servers, publish a page that shows each server's name.

## Do it
Write your own `my-site.yml` first (don't peek!), then compare with `solution/site.yml`.
```bash
cd 02-playbook
ansible-playbook solution/site.yml --syntax-check
ansible-playbook solution/site.yml --check          # dry run
ansible-playbook solution/site.yml                  # real run
ansible-playbook solution/site.yml                  # again -> changed=0 (idempotent!)
curl http://localhost:8081      # Hello from web1
curl http://localhost:8082      # Hello from web2
```
Useful flags: `-v/-vvv` (verbosity), `--limit web1`, `--list-tasks`, `--step`.

## Your tasks
1. Add a task that creates a file `/var/www/html/health.txt` with the text `ok`.
2. Add `tags:` to each task, then run only one: `--tags page`.
3. Add a second play that targets `db` and installs `curl` + `htop`.
4. Break it on purpose (typo in a module name, wrong indentation). Read the error.

## Understand
- Why is `become: true` needed?
- What does `changed` vs `ok` mean in the recap? Why is idempotence important?
- What does `--check` do, and where can it be wrong?
- Why `use: service` here? (Containers have no systemd.)
