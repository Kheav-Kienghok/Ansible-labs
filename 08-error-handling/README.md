# 08 - Error Handling (course section 12)

## Concept
By default a failed task stops the play for that host. You control that with:

| Keyword | Effect |
|---------|--------|
| `ignore_errors: true` | continue even if the task fails |
| `failed_when:` | define yourself what "failed" means |
| `changed_when:` | define what "changed" means (e.g. `false` for read-only commands) |
| `block / rescue / always` | try / catch / finally |
| `any_errors_fatal: true` | one host fails -> stop ALL hosts |
| `max_fail_percentage` | tolerate some failures in a batch |
| `assert` / `fail` | validate input early with a clear message |

## Goal
See each mechanism in action and understand when to use which.

## Do it
```bash
cd 08-error-handling
ansible-playbook solution/errors.yml
ansible-playbook solution/errors.yml -e must_be_set=yes     # assert passes
ansible db1 -m command -a "cat /tmp/rescued.txt"
```
(The first run ends with a deliberate assert failure on the last play - read the message.)

## Your tasks
1. Remove `ignore_errors` from the first task: see the play stop, then put it back.
2. Make `failed_when` also fail when output contains "ERROR".
3. In the block, change the failing command to a succeeding one: `rescue` is skipped,
   `always` still runs.
4. Add `any_errors_fatal: true` to a play where `web2` fails; compare to the default.
5. Use `--start-at-task "Name"` and `--step` to resume/step through a playbook.

## Understand
- `ignore_errors` vs `failed_when: false` - what is the difference in the recap?
- Why does `command: grep` need `failed_when` (rc=1 means "no match", not an error)?
- Where would you use `block/rescue` in real life? (rollbacks, notifications, cleanup)
- Which is worse in production: hiding errors with `ignore_errors` or stopping early? Why?
