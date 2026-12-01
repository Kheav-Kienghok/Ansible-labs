# 07 - Loops (course section 11)

## Concept
`loop:` repeats a task over a list; the current item is `{{ item }}`.
- list of strings -> packages, paths
- list of dicts -> users with several attributes (`item.name`, `item.shell`)
- `dict2items` filter -> loop over a dictionary
- `loop_control: {label: ..., loop_var: ...}` -> tidy output / avoid name clashes
- `until` + `retries` + `delay` -> retry a task until it succeeds

## Goal
Create several users, directories and packages with one task each, then retry a check.

## Do it
```bash
cd 07-loops
ansible-playbook solution/loops.yml
ansible db1 -m command -a "getent passwd alice bob carol"
ansible web -b -m command -a "ls -l /srv/apps"
```

## Your tasks
1. Add user `dave` (shell `/bin/sh`) to the `users` list and re-run: only 1 change.
2. Change the package loop to also install `tree` and `jq`.
3. Loop over a dictionary: `ports: {http: 80, https: 443}` and print `name=port` using
   `dict2items`.
4. Remove all users with the same list but `state: absent` (use a variable `user_state`).
5. Nested loops: use `loop: "{{ ['web1','web2'] | product(['a','b']) | list }}"` and print
   `item.0-item.1`.

## Understand
- Why use `loop_control.label`?
- `loop` vs old `with_items` - which should you write today?
- How do you loop over a task with `register`? (`results` list)
- When is `until` better than a plain `wait_for`?
