---
name: status
description: Quick status check of all departments, current phase, and active blockers
user_invocable: true
---

# /status — Quick Status Skill

## Trigger

User runs `/status` or asks "what's the status?"

## Steps

1. Read STATE.md for current phase and department status
2. Read BLOCKED.md for active blockers
3. Read PHASES.md for phase progress
4. Quick-scan each department's latest OUTBOX entry
5. Output concise status report

## Output Format

```
Phase: [N] — [Name] ([STATUS])
Progress: [X/Y deliverables complete]

Departments:
  Strategy & Research:     [status] — [current task or idle]
  Product:                 [status] — [current task or idle]
  Marketing:               [status] — [current task or idle]
  Sales & Outreach:        [status] — [current task or idle]
  Finance & Operations:    [status] — [current task or idle]
  Customer Success:        [status] — [current task or idle]
  Continuous Improvement:  [status] — [current task or idle]

Blockers: [count] active
  [list if any]

Key Metrics:
  Revenue: $[X] | Customers: [N] | Pipeline: [N] leads

Next milestone: [what needs to happen for phase gate]
Human review needed: [yes/no — what for]
```
