# 06 - Conditionals (course section 10)

## Concept
`when:` runs a task only if a Jinja2 expression is true (no `{{ }}` needed inside `when`).
Inputs: facts, variables, `register` results, group membership.

Operators: `==  !=  and  or  not  in  is defined  is search  is succeeded`

## Goal
One playbook that behaves differently per host/OS/environment.

## Do it
```bash
cd 06-conditionals
ansible-playbook solution/when.yml
ansible-playbook solution/when.yml -e env=prod      # different branch
ansible-playbook solution/when.yml --limit db1      # web-only tasks are skipped
```
Read the output: `skipping:` lines are the conditionals doing their job.

## Your tasks
1. Add a task that installs `nginx` only when `'web' in group_names`.
2. Add a task that runs only on `web2` AND only when `env != 'prod'`.
3. Use `stat` + `register` to create `/tmp/first-run` only if it doesn't exist.
4. Use `when: result.stdout is search("Ubuntu")` on the output of `cat /etc/os-release`.
5. Add a `fail:` task with `when: ansible_facts['memtotal_mb'] < 100000` and a clear message
   (read it, then remove it).

## Understand
- Why no `{{ }}` in `when`?
- What does a skipped task return? How does that affect later tasks using `register`?
- `when` with a list = AND. How do you write OR?
- `is defined` vs `default()`: when use which?
