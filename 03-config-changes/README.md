# 03 - Config Changes (course section 7)

## Concept
Four ways to change files on servers, from blunt to precise:

| Module | Use when |
|--------|----------|
| `copy` | you own the whole file (static content) |
| `template` | whole file with variables (Jinja2) - see lab 04/05 |
| `lineinfile` | change/ensure ONE line in a file you don't own |
| `blockinfile` | manage a marked multi-line block |

Also: `backup: true`, `validate:`, and `--check --diff` to preview changes.

## Goal
Harden nginx: hide the version, add security headers, validate before applying.

## Do it
```bash
cd 03-config-changes
ansible-playbook solution/config.yml --check --diff     # preview
ansible-playbook solution/config.yml                    # apply
ansible-playbook solution/config.yml                    # idempotent -> changed=0
curl -I http://localhost:8081      # look for X-Frame-Options + no nginx version
ansible web1 -b -m command -a "grep server_tokens /etc/nginx/nginx.conf"
```

## Your tasks
1. Change the `lineinfile` task to set `worker_connections 2048;` in nginx.conf
   (hint: `regexp: '^\s*worker_connections'`).
2. Add a `blockinfile` that appends a "managed by Ansible" comment block to
   `/etc/nginx/conf.d/security.conf` with `marker: "# {mark} ANSIBLE"`.
3. Run with `--diff` after editing the file by hand on a node
   (`docker exec web1 sh -c 'echo junk >> /etc/nginx/conf.d/security.conf'`) and watch Ansible repair it.

## Understand
- Why is `lineinfile` + `regexp` idempotent while `shell: echo >> file` is not?
- What does `backup: true` create? Where?
- Why restart nginx here and not rely on it automatically? (Handlers fix this in lab 04.)
