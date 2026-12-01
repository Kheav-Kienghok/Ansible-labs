# 04 - Handlers (course section 8)

## Concept
A **handler** is a task that runs only when notified by a task that reported `changed`,
and it runs **once at the end of the play** even if notified many times.
Typical use: reload/restart a service after config changes.

## Goal
Template an nginx config and reload nginx only when the config really changed.

## Do it
```bash
cd 04-handlers
ansible-playbook solution/site.yml     # 1st run: config changed -> handler runs
ansible-playbook solution/site.yml     # 2nd run: nothing changed -> handler SKIPPED
```
Now change `x_frame_options` (line in the playbook `vars:`) to `DENY` and run again:
handler fires once on each web server. Verify: `curl -I http://localhost:8081`.

## Your tasks
1. Add a second task that changes `/var/www/html/index.html` and notify the same handler
   using the `listen:` keyword (`listen: "web config changed"`), then notify by that topic.
2. Use `meta: flush_handlers` so nginx reloads *before* a following `uri` check task
   (`uri: url=http://localhost status_code=200` runs on the node itself).
3. Make a task fail after the config task (e.g. `command: /bin/false`) and observe that the
   handler does NOT run on failure. Then try `--force-handlers` flag semantics (read docs).

## Understand
- Why can 5 notifying tasks trigger only one restart?
- When exactly do handlers run? How do you change that?
- Handler names must match `notify:` exactly - what happens if they don't?
- `reloaded` vs `restarted`: which is safer for nginx?
