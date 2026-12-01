# 10 - Ansible Galaxy (course section 14)

## Concept
Galaxy (galaxy.ansible.com) is the hub for community **roles** and **collections**.
- **Collection** = bundle of modules, plugins, roles (`community.general`, `ansible.posix`)
- **Role** = reusable automation (`geerlingguy.git`)
- `requirements.yml` pins what your project needs, so anyone can reproduce your setup.

## Goal
Install a collection and a role from Galaxy via `requirements.yml` and use them.

## Do it
```bash
cd 10-ansible-galaxy
ansible-galaxy collection install -r solution/requirements.yml -p collections
ansible-galaxy role install -r solution/requirements.yml -p roles
ansible-galaxy collection list -p collections
ansible-galaxy role list -p roles
ansible-doc -t module community.general.ini_file | head -20     # read module docs
ansible-playbook solution/galaxy.yml
ansible web1 -b -m command -a "cat /etc/lab/app.ini"
ansible all -b -m command -a "git --version"
```
(`ansible.cfg` here already points `roles_path` and `collections_path` to local folders.)

## Your tasks
1. Search Galaxy from the CLI: `ansible-galaxy role search nginx --author geerlingguy`.
2. Look at an installed role's files: `ls roles/geerlingguy.git` - find its `defaults/main.yml`.
3. Override one of its variables in the playbook `vars:` and re-run.
4. Pin a version in `requirements.yml` (`version: "3.0.0"` style) and reinstall with `--force`.
5. Create your own skeletons:
   ```bash
   ansible-galaxy role init roles/my_role
   ansible-galaxy collection init mylab.tools --init-path collections/ansible_collections
   ```
   Read the generated `galaxy.yml` / `meta/main.yml` - that's what you'd publish.

## Understand
- Role vs collection: what does each contain and how do you call them (`FQCN`)?
- Why use fully-qualified names like `community.general.ini_file`?
- Why pin versions in `requirements.yml`? What could break if you don't?
- How do you trust a third-party role? (read the code, check downloads, maintainer, pin it)
