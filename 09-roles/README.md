# 09 - Roles (course section 13)

## Concept
A role packages tasks + handlers + templates + defaults into a reusable unit with a fixed
layout. Your playbook becomes tiny: *which hosts get which roles*.

```
roles/nginx_site/
  defaults/main.yml    # lowest-precedence variables (safe defaults, easy to override)
  tasks/main.yml
  handlers/main.yml
  templates/*.j2
  meta/main.yml        # metadata, dependencies
```

## Goal
Turn labs 02-05 into ONE role and reuse it with different variables per host.

## Do it
```bash
cd 09-roles
ansible-playbook solution/site.yml
curl http://localhost:8081      # "Lab Shop (web1)"
curl http://localhost:8082      # "Lab Shop (web2)"  + different title from host var
curl -I http://localhost:8081
```
Create your OWN role skeleton to see the standard layout:
```bash
ansible-galaxy role init roles/my_role
tree roles/my_role
```

## Your tasks
1. Override `site_title` for `web2` only (in the playbook `vars` under `roles:` or a
   `host_vars/web2.yml`) and re-run.
2. Add a new default `site_footer` and show it in `index.html.j2`.
3. Add a `tags:` entry on the role in the play and run with `--tags nginx`.
4. Create a second role `common` (installs curl + sets a motd) and run it before
   `nginx_site`; declare it as a dependency in `meta/main.yml`.
5. Run `ansible-playbook solution/site.yml --list-tasks` to see the role tasks.

## Understand
- Why do role defaults sit at the lowest variable precedence?
- `roles:` vs `import_role` vs `include_role` - when static vs dynamic?
- What goes in `defaults/` vs `vars/`?
- How do handlers inside a role get triggered from role tasks?
