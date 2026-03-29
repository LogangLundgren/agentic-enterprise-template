---
name: retro
description: Run a structured business retrospective after a phase or milestone
user_invocable: true
---

# /retro — Business Retrospective Skill

## Trigger

User runs `/retro` after completing a phase or reaching a milestone.

## Steps

1. Read PHASES.md to identify which phase just completed
2. Read ALL department LOGs for the phase period
3. Read ALL department OUTBOXes for the phase period
4. Read DECISIONS.md for decisions made during the phase
5. Read BLOCKED.md for blockers encountered
6. Read STATE.md for metrics
7. For each department, analyze:
   - Tasks completed vs assigned
   - Blockers encountered and resolution time
   - Quality of outputs
   - Communication effectiveness
8. Cross-department analysis:
   - Were INBOXes processed promptly?
   - Did blocking work get done first?
   - Did decisions need to be reversed?
   - Were there communication gaps?
9. Generate retrospective report:
   - **What worked well** (keep doing)
   - **What didn't work** (stop doing)
   - **What to try next** (start doing)
   - **Key metrics** (with trend arrows)
   - **Action items** (specific, assigned, with deadlines)
10. Write report to `docs/retrospectives/retro-phase-{N}-{date}.md`
11. Write action items to CEO INBOX for routing
12. Log to Continuous Improvement LOG.md

## Output

Retrospective report with keep/stop/start framework, metrics summary, and actionable next steps.
