# CONTINUOUS_IMPROVEMENT.md — Three-Loop CI System

> **The Continuous Improvement Manager department owns this process.**
> **The CEO/Orchestrator reviews improvement proposals and approves changes.**

---

## Philosophy

Every business cycle is a learning opportunity. This system ensures that lessons learned are captured, analyzed, and applied — not just discussed and forgotten.

Three improvement loops operate at different cadences:

1. **Capture** — During execution, in real time
2. **Retrospective** — After milestones, structured review
3. **Improvement** — Between cycles, apply changes

The goal is compound improvement: each phase should run measurably better than the last.

---

## Loop 1: Capture (During Execution)

### How It Works

As departments execute their tasks, they flag friction points, process gaps, and template issues in real time. This happens organically as part of normal work — no separate "improvement meeting" needed.

### When to Capture

- A process takes longer than expected — why?
- A handoff between departments causes confusion — what was unclear?
- A template field is missing or unhelpful — what should change?
- A quality gate catches something that should have been prevented earlier
- A task has to be redone because requirements were ambiguous
- An outreach sequence underperforms expectations — what can be learned?

### Capture Mechanism

Departments write `TEMPLATE_IMPROVEMENT` entries to their OUTBOX.md using this format:

```markdown
## [DATE] TEMPLATE_IMPROVEMENT — [Brief Description]

**Category:** [see categories below]
**Severity:** CRITICAL | ENHANCEMENT | NICE_TO_HAVE
**Description:** [What happened and why it's a problem]
**Suggested Fix:** [How the process/template could be improved]
**Affected Files:** [Which template files or processes need updating]
**Source:** [Department that identified the issue]
```

### Capture Categories

| Category | Description |
|---|---|
| INTAKE_GAP | Missing or unclear information in the INTAKE.md template |
| ROLE_CLARITY | Department role boundaries are ambiguous or overlapping |
| OWNERSHIP_AMBIGUITY | Unclear who owns a file, process, or decision |
| QUALITY_GATE | Quality gate criteria are missing, too strict, or too lenient |
| COMMUNICATION | INBOX/OUTBOX system has friction or gaps |
| PHASE_STRUCTURE | Phase definitions, ordering, or dependencies need adjustment |
| STANDARDS | STANDARDS.md is missing a needed rule or has an impractical one |
| TOOLING | Tool or integration is missing, broken, or underperforming |
| PROCESS | A workflow or SOP is inefficient or unclear |
| METRICS | Metrics are missing, misleading, or not actionable |

---

## Loop 2: Retrospective (After Milestones)

### When Retrospectives Happen

- After every phase completion (Phase 0, Phase 1, etc.)
- After a major blocker is resolved
- After a significant pivot or strategy change
- Monthly, even if no formal milestone was reached

### Retrospective Format

#### Per-Department Review

For each active department, evaluate:

```markdown
### [Department Name] — Phase [X] Retrospective

**Tasks Completed:** [count]
**Tasks Blocked:** [count]
**Average Task Duration:** [estimate]

**What Worked Well:**
- [specific thing that went smoothly]

**What Didn't Work:**
- [specific friction point or failure]

**Key Learnings:**
- [insight that should inform future work]

**Process Change Requests:**
- [specific change to suggest]
```

#### Cross-Department Patterns

After reviewing each department individually, look for patterns that span multiple departments:

- Are the same blockers appearing across departments?
- Are handoffs between specific departments consistently slow?
- Are certain types of tasks systematically underestimated?
- Is communication breaking down at predictable points?

#### Metric Trends

Compare current metrics against previous phase:

```markdown
### Metric Trends — Phase [X-1] vs Phase [X]

| Metric | Phase [X-1] | Phase [X] | Delta | Assessment |
|---|---|---|---|---|
| Revenue | $X | $Y | +/- Z% | On Track / Behind / Ahead |
| Customers | X | Y | +/- Z | |
| Outreach Response Rate | X% | Y% | +/- Z pp | |
| Time to Close | X days | Y days | +/- Z days | |
```

#### Action Items

Every retrospective must produce concrete action items:

```markdown
### Action Items

| # | Action | Owner | Deadline | Status |
|---|---|---|---|---|
| 1 | [specific action] | [department] | [date] | OPEN |
```

---

## Loop 3: Improvement (Between Cycles)

### How It Works

Between phases (or during planned improvement sprints), the Continuous Improvement Manager aggregates all captured issues and retrospective findings, then applies changes.

### Improvement Process

1. **Aggregate** — Collect all TEMPLATE_IMPROVEMENT entries from department OUTBOXes and all retrospective action items
2. **Prioritize** — Rank by severity and frequency (issues flagged by multiple departments get priority)
3. **Propose** — Write improvement proposals to OUTBOX for CEO review
4. **Apply** — After CEO approval, update the affected files (playbooks, SOPs, templates, STANDARDS.md, etc.)
5. **Version Bump** — Increment the template version in CLAUDE.md and document what changed
6. **Communicate** — Notify all departments of changes via their INBOXes

### What Gets Updated

- **CLAUDE.md** — Process rules, communication protocols, phase definitions
- **STANDARDS.md** — New or revised standards based on lessons learned
- **PHASES.md** — Phase structure, quality gates, task definitions
- **Department ROLE.md files** — Clarified responsibilities, updated SOPs
- **Playbooks** — Tactical guides refined with real-world experience
- **Templates** — Outreach templates, content templates, report templates

---

## Continuous Improvement Manager Responsibilities

The Continuous Improvement Manager department has specific CI duties:

### During Execution (Loop 1)
- Monitor all department OUTBOXes for TEMPLATE_IMPROVEMENT entries
- Maintain a running log of captured issues in their own LOG.md
- Flag urgent process issues to the CEO immediately (don't wait for retrospective)

### After Milestones (Loop 2)
- Facilitate retrospectives by preparing the per-department review template
- Compile cross-department patterns and metric trends
- Draft the retrospective report for CEO review
- Track action items to completion

### Between Cycles (Loop 3)
- Aggregate and prioritize all improvement proposals
- Draft specific changes to affected files
- Submit proposals to CEO via OUTBOX
- Apply approved changes and update version numbers
- Verify that improvements actually resolve the original issue in the next cycle

### Ongoing
- Maintain a "lessons learned" database that persists across phases
- Track improvement velocity: are we getting better at getting better?
- Identify systemic issues vs. one-off problems
- Recommend process experiments (try a new approach, measure results, keep or revert)

---

## Metric Categories to Track

### Revenue Metrics
- Monthly Recurring Revenue (MRR)
- Annual Recurring Revenue (ARR)
- Average Revenue Per User (ARPU)
- Customer Lifetime Value (CLV)
- Revenue growth rate (month-over-month, quarter-over-quarter)

### Marketing Metrics
- Website traffic (unique visitors, page views)
- Content engagement (time on page, bounce rate, shares)
- Email list growth rate
- Email open rate and click-through rate
- Social media reach and engagement rate
- Cost per lead (CPL)
- Marketing qualified leads (MQLs)

### Sales Metrics
- Outreach volume (messages sent per week)
- Response rate (by channel)
- Meeting/demo booking rate
- Pipeline value (total and by stage)
- Win rate (deals closed / deals created)
- Average deal size
- Sales cycle length (days from first touch to close)
- Cost per acquisition (CPA)

### Customer Metrics
- Net Promoter Score (NPS)
- Customer Satisfaction Score (CSAT)
- Churn rate (monthly and annual)
- Retention rate
- Support ticket volume and resolution time
- Feature request frequency (top requested features)
- Customer health score distribution

### Operational Metrics
- Task completion rate per phase
- Blocker frequency and resolution time
- Department throughput (tasks completed per session)
- Process improvement velocity (improvements applied per cycle)
- Template version progression
- Cross-department handoff time
- Quality gate pass rate (first attempt vs. rework needed)
