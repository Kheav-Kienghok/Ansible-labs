# 05 - Variables (course section 9)

## Concept
Variables make playbooks reusable. Sources (low -> high precedence, simplified):
role defaults < `group_vars/all` < `group_vars/<group>` < `host_vars/<host>` <
play `vars:` < `register`/`set_fact` < `-e` extra vars (always wins).

Also: **facts** (`ansible_facts`, gathered automatically) and **magic variables**
(`inventory_hostname`, `groups`, `hostvars`, `group_names`).

## Goal
Render an info page per server using variables from every level, and see who wins.

## Do it
```bash
cd 05-variables                   # group_vars/ and host_vars/ sit next to the playbook (solution/)
ansible-playbook solution/vars.yml
curl http://localhost:8081/info.html
curl http://localhost:8082/info.html
ansible-playbook solution/vars.yml -e "app_name=OVERRIDDEN"     # -e beats everything
ansible web1 -m debug -a "var=hostvars[inventory_hostname]" | head -40
ansible web1 -m setup -a "filter=ansible_distribution*"
```
## Your tasks
1. Add `app_version` to `group_vars/all.yml` and print it in the page.
2. Override it only for `db1` via `host_vars/db1.yml`; run the play against `lab`.
3. Use `register` to capture `uptime -p` and show it in the page.
4. Use `vars_prompt` or `-e @extra.yml` to feed a variable from a file.
5. (Bonus) Encrypt a secret: `ansible-vault create secret.yml`, include it with
   `vars_files`, run with `--ask-vault-pass`.

## Understand
- Where do you put a value shared by ALL web servers vs ONE server?
- Why does `-e` win? Why is that useful and dangerous?
- Difference between `vars`, `register`, `set_fact`.
- What are facts, and what does `gather_facts: false` save?
