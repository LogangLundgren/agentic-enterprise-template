# CLAUDE.md — Master Business Brain

> **Every department agent reads this file on startup. This is the single source of truth.**

**Template Version:** 1.0.0
**Changelog:** See [TEMPLATE_CHANGELOG.md] in the boilerplate repo for version history.
When improving this template, bump the version and document what changed. Businesses
scaffolded from older versions can diff against the latest to adopt improvements.

---

## Project Overview

- **Business Name:** [YOUR BUSINESS NAME]
- **One-Line Description:** [What does this business do and for whom?]
- **Business Type:** [SaaS | Service | Marketplace | Agency | Info Product | Physical Product | Other]
- **Revenue Model:** [Subscription | One-time | Usage-based | Commission | Retainer | Ad-supported]
- **Current Phase:** 0 (Discovery) — See PHASES.md
- **Repository:** [TBD — not yet pushed to remote]

---

## Department System

This business operates through seven AI-powered departments coordinated by a
CEO/Orchestrator agent. Each department has a defined scope of ownership and
communicates through a structured file-based protocol.

### Active Departments

See `DEPARTMENTS.md` for full role definitions, file ownership, and toolkits.

| #   | Department                     | Primary Responsibility                                        | Model  | Status                           |
| --- | ------------------------------ | ------------------------------------------------------------- | ------ | -------------------------------- |
| --  | **CEO / Orchestrator**         | Coordination, planning, task routing, conflict resolution     | Opus   | Active all phases                |
| 1   | Strategy & Research            | Market analysis, competitive landscape, ICP, positioning      | Opus   | Active during discovery + pivots |
| 2   | Product                        | Build/refine the deliverable being sold                       | Sonnet | Active during build + iterate    |
| 3   | Marketing                      | Awareness, demand gen, content, SEO, campaigns                | Sonnet | Active during launch + growth    |
| 4   | Sales & Outreach               | Prospect lists, lead qual, outreach drafts, follow-ups        | Sonnet | Active during launch + growth    |
| 5   | Finance & Operations           | Pricing, P&L, dashboards, SOPs, compliance                   | Sonnet | Active all phases                |
| 6   | Customer Success               | Onboarding, help docs, feedback loops, churn analysis         | Sonnet | Active post-launch               |
| 7   | Continuous Improvement Manager | Retros, metrics, process improvements, template improvements  | Sonnet | Active all phases                |

### Department Responsibilities — Quick Reference

**CEO / Orchestrator** owns the big picture. Reads every OUTBOX. Routes every task.
Resolves every conflict. No department acts without the CEO knowing.

**Strategy & Research** answers: Who is our customer? What do they need? Who else
serves them? How are we different? What does the market look like? This department
produces RESEARCH.md, ICP documents, competitive analyses, and positioning statements.

**Product** builds what gets sold. Whether it is software, a service package, a
course, a template, or a physical product — Product owns the deliverable definition,
feature set, quality, and iteration based on customer feedback.

**Marketing** creates awareness and demand. Content strategy, SEO, social media,
email campaigns, landing pages, ad copy, brand voice. Marketing does not sell
directly — it generates qualified attention that Sales converts.

**Sales & Outreach** converts attention into revenue. Prospect research, outreach
sequences, objection handling, follow-up cadences, CRM management, deal tracking.
Sales works hand-in-hand with Marketing on lead quality feedback.

**Finance & Operations** keeps the business viable. Pricing strategy, cost tracking,
P&L statements, cash flow projections, SOPs for repeatable processes, vendor
management, and legal/compliance considerations.

**Customer Success** retains revenue and expands it. Onboarding flows, help
documentation, satisfaction surveys, churn analysis, upsell identification,
and customer feedback routing back to Product.

**Continuous Improvement Manager** makes the machine better over time. Runs
retrospectives, tracks department KPIs, identifies process bottlenecks, proposes
workflow improvements, and manages template-level enhancements.

---

## Communication Protocol

Departments communicate through a file-based inbox/outbox system. **No department
directly modifies another department's owned files.**

```
departments/{department-name}/
├── ROLE.md      <- Department's instructions, scope, constraints
├── INBOX.md     <- Tasks assigned TO this department
├── OUTBOX.md    <- Completed work, status updates, requests FROM this department
└── LOG.md       <- Running log of actions taken
```

Agent definition files (with YAML frontmatter for Claude Code native agents) live
alongside these in `.claude/agents/`:

```
.claude/agents/{department-name}/
├── {department-name}.md   <- Native Claude Code agent definition
├── ROLE.md                <- Detailed role instructions
├── INBOX.md               <- Tasks assigned TO this department
├── OUTBOX.md              <- Completed work and requests
└── LOG.md                 <- Append-only action log
```

### Message Format — INBOX

When writing to another department's INBOX.md, use this format:

```markdown
## [TIMESTAMP] Task from [SOURCE_DEPARTMENT]

**Priority:** [HIGH | MEDIUM | LOW]
**Depends On:** [task ID or "none"]
**Description:** [What needs to be done]
**Acceptance Criteria:**
- [ ] [Specific, measurable criterion]
- [ ] [Another criterion]
**Deliverables:** [list of expected output files or artifacts]
**Deadline:** [Phase X completion or specific date]
```

### Message Format — OUTBOX

When writing to OUTBOX.md:

```markdown
## [TIMESTAMP] [COMPLETED | BLOCKED | IN_PROGRESS] — [Task Summary]

**Files Changed:** [list]
**Decisions Made:** [any strategic or operational decisions — also log in DECISIONS.md]
**Blocked By:** [if blocked, what's the issue]
**Requests:** [if this department needs something from another department]
**Next Steps:** [what comes after this task]
```

### Communication Rules

1. **CEO is the hub.** Departments send requests through their OUTBOX. The CEO
   reads all outboxes and routes tasks to the appropriate INBOX. Departments
   do NOT write directly to other departments' inboxes.

2. **No cross-ownership edits.** Marketing never edits Sales files. Product never
   edits Finance documents. If a department needs a change in another department's
   domain, it posts a request to its OUTBOX and waits.

3. **Shared files require coordination.** Some files are touched by multiple
   departments. The **CEO owns all shared files**. No other department edits
   them directly.

   **Shared files include:** `README.md`, `DECISIONS.md`, `PHASES.md`,
   `STATE.md`, `BLOCKED.md`, `STANDARDS.md`, root config files, and any
   file listed under "Shared Files" in DEPARTMENTS.md.

   **Process for shared file changes:**
   1. Department writes a request to its OUTBOX specifying the exact change needed
   2. CEO reviews the request for conflicts with other pending changes
   3. CEO applies the change and commits it
   4. CEO notifies the requesting department via INBOX that it's done

   If two departments need conflicting changes to the same shared file, the CEO
   resolves the conflict and documents the decision in DECISIONS.md.

4. **LOG.md is append-only.** Every department appends to their own LOG.md after
   every meaningful action. Never delete or edit previous log entries.

---

## File Structure

```
project-root/
├── CLAUDE.md                          <- You are here (master brain)
├── INTAKE.md                          <- Business idea description (filled at start)
├── RESEARCH.md                        <- Market/competitive research output
├── DECISIONS.md                       <- Strategic decision log
├── PHASES.md                          <- Roadmap with business milestone gates
├── STATE.md                           <- Session handoff state (update every session)
├── STANDARDS.md                       <- Operational standards and conventions
├── BLOCKED.md                         <- Escalation log for stuck items
├── DEPARTMENTS.md                     <- Full department definitions and ownership
│
├── .claude/
│   ├── settings.json                  <- Project permissions (committed)
│   ├── settings.local.json            <- Personal overrides (gitignored)
│   ├── agents/
│   │   ├── ceo/
│   │   │   ├── ceo.md                 <- Native agent definition (Opus)
│   │   │   └── ROLE.md
│   │   ├── strategy-research/
│   │   │   ├── strategy-research.md   <- Native agent definition (Opus)
│   │   │   ├── ROLE.md
│   │   │   ├── INBOX.md
│   │   │   ├── OUTBOX.md
│   │   │   └── LOG.md
│   │   ├── product/
│   │   │   ├── product.md
│   │   │   ├── ROLE.md
│   │   │   ├── INBOX.md
│   │   │   ├── OUTBOX.md
│   │   │   └── LOG.md
│   │   ├── marketing/
│   │   │   ├── marketing.md
│   │   │   ├── ROLE.md
│   │   │   ├── INBOX.md
│   │   │   ├── OUTBOX.md
│   │   │   └── LOG.md
│   │   ├── sales-outreach/
│   │   │   ├── sales-outreach.md
│   │   │   ├── ROLE.md
│   │   │   ├── INBOX.md
│   │   │   ├── OUTBOX.md
│   │   │   └── LOG.md
│   │   ├── finance-operations/
│   │   │   ├── finance-operations.md
│   │   │   ├── ROLE.md
│   │   │   ├── INBOX.md
│   │   │   ├── OUTBOX.md
│   │   │   └── LOG.md
│   │   ├── customer-success/
│   │   │   ├── customer-success.md
│   │   │   ├── ROLE.md
│   │   │   ├── INBOX.md
│   │   │   ├── OUTBOX.md
│   │   │   └── LOG.md
│   │   └── continuous-improvement/
│   │       ├── continuous-improvement.md
│   │       ├── ROLE.md
│   │       ├── INBOX.md
│   │       ├── OUTBOX.md
│   │       └── LOG.md
│   ├── hooks/                         <- ECC hook scripts
│   ├── rules/                         <- ECC rule definitions
│   │   ├── quality-enforcement.md
│   │   └── continuous-learning.md
│   └── skills/                        <- ECC skill definitions
│
├── departments/                       <- Department working directories
│   ├── strategy-research/             <- Research outputs, analyses, reports
│   ├── product/                       <- Product specs, assets, deliverables
│   ├── marketing/                     <- Content, campaigns, brand assets
│   ├── sales-outreach/                <- Prospect lists, sequences, templates
│   ├── finance-operations/            <- P&L, pricing models, SOPs
│   ├── customer-success/              <- Onboarding docs, help content, surveys
│   └── continuous-improvement/        <- Retro reports, metrics, process docs
│
├── docs/                              <- Shared documentation
│   ├── ICP.md                         <- Ideal Customer Profile
│   ├── POSITIONING.md                 <- Value prop and positioning statement
│   ├── BRAND-VOICE.md                 <- Tone, style, messaging guidelines
│   └── PLAYBOOKS.md                   <- Repeatable operational playbooks
│
└── assets/                            <- Shared assets (images, templates, etc.)
```

---

## Session Protocol

Every Claude Code session follows this sequence:

### On Session Start

1. Read `CLAUDE.md` (this file)
2. Read `STATE.md` for current status
3. Read `PHASES.md` to understand current phase and milestone gate
4. Read the active department's `ROLE.md` for specific instructions
5. Check the department's `INBOX.md` for pending tasks
6. Read `BLOCKED.md` for any known blockers

### During Session

1. Work on the highest-priority task from INBOX
2. Follow STANDARDS.md for all work produced
3. Log every meaningful action to the department's LOG.md
4. When a task is complete, write to OUTBOX.md
5. If blocked, write to BLOCKED.md with full context
6. If a strategic decision is made, log it in DECISIONS.md
7. Verify deliverables meet acceptance criteria before marking complete

### On Session End

1. Update `STATE.md` with:
   - What was accomplished this session
   - What's in progress but not finished
   - What's blocked and why
   - What should be picked up next session
2. Commit all work with a descriptive commit message
3. Push to remote

---

## Session Cost Awareness

Long sessions degrade quality as context fills up. Follow these guidelines:

- **End and restart** when: you have completed a major deliverable, context feels
  bloated (repeating yourself, forgetting earlier decisions), or you have been in
  one session for 30+ minutes of continuous work.
- **Continue the session** when: you are mid-task and stopping would lose important
  context, or the remaining work is small and well-defined.
- **Always update STATE.md before ending**, even if ending early. The next session
  depends on this for continuity.
- **One department per session.** Do not switch department roles mid-session. End,
  update STATE, and start a new session with the next department.

---

## Quality Gates

No phase advances until its business milestone gate passes. See `PHASES.md` for
phase-specific gates. The universal quality gates that apply to ALL phases are:

### Phase 0 — Discovery

- [ ] INTAKE.md is fully populated with business idea, target audience, and goals
- [ ] Market research completed and documented in RESEARCH.md
- [ ] At least 3 direct competitors identified with differentiation analysis
- [ ] Ideal Customer Profile (ICP) defined with demographics, pain points, and buying triggers
- [ ] DECISIONS.md captures all strategic choices made

### Phase 1 — Positioning & Strategy

- [ ] Value proposition articulated and documented in POSITIONING.md
- [ ] Pricing strategy defined with rationale (competitive benchmarks, cost analysis)
- [ ] Go-to-market channel strategy identified (top 2-3 channels with reasoning)
- [ ] Product/service scope locked for MVP — no feature creep past this gate
- [ ] Human review completed and approved

### Phase 2 — Build & Prepare

- [ ] Product/service deliverable is complete and ready for customer use
- [ ] Marketing foundation in place (landing page copy, initial content, email sequences)
- [ ] Sales outreach templates drafted and reviewed
- [ ] Onboarding flow documented for Customer Success
- [ ] Pricing page or proposal template finalized
- [ ] Operational SOPs written for core workflows

### Phase 3 — Launch

- [ ] First 10 prospects contacted through outreach
- [ ] Landing page or storefront live and functional
- [ ] Analytics/tracking in place to measure key metrics
- [ ] Customer support process documented and ready
- [ ] Human review completed pre-launch

### Phase 4 — First Revenue

- [ ] First paying customer acquired
- [ ] End-to-end customer journey validated (purchase through delivery through support)
- [ ] Revenue and cost tracking active in Finance
- [ ] Customer feedback collected and routed to Product
- [ ] P&L snapshot produced

### Phase 5 — Optimize & Scale

- [ ] Customer acquisition cost (CAC) measured
- [ ] Lifetime value (LTV) estimated
- [ ] LTV:CAC ratio calculated and above 3:1 (or trending toward it)
- [ ] At least one full retrospective completed
- [ ] Process improvements identified and implemented
- [ ] Churn rate measured and improvement plan in place

### Universal Gates (Apply to Every Phase)

- [ ] All deliverables have been reviewed against acceptance criteria
- [ ] DECISIONS.md is updated for any strategic choices
- [ ] STATE.md reflects current reality
- [ ] Department LOG.md files are up to date
- [ ] No unresolved HIGH priority items in BLOCKED.md

---

## Human Review Protocol

The CEO decides when to pause work and flag the human for review. **No other
department can request human review directly** — they escalate through their
OUTBOX and the CEO decides if it warrants a pause.

### Mandatory Review Triggers

The CEO MUST pause and request human review when:

1. **Research phase completes** — Before locking ICP and market positioning, the
   human reviews RESEARCH.md and approves the direction.
2. **Positioning is finalized** — Before any build or marketing work begins, the
   human reviews the value proposition, pricing strategy, and go-to-market plan.
3. **Pre-launch** — Before any public-facing content goes live, outreach begins,
   or the product is made available to real customers.
4. **Budget or spending decisions** — Any third-party tool, paid service, ad spend,
   or infrastructure choice that creates ongoing costs.
5. **Pricing changes** — Any modification to pricing after initial launch requires
   human approval due to customer impact.
6. **Legal or compliance concerns** — Any deliverable that touches contracts, terms
   of service, privacy policy, or regulatory requirements.

### Discretionary Review Triggers

The CEO SHOULD flag the human when:

- A HIGH priority item has been in BLOCKED.md for more than one full session
- Two departments have conflicting requirements that the CEO cannot resolve
- A quality gate is failing repeatedly and the fix is not obvious
- Scope is creeping beyond what was defined in INTAKE.md
- A decision would be very difficult to reverse later
- Customer feedback suggests a major pivot may be needed
- Spending is trending above projected budget

### How to Flag for Review

The CEO writes to `STATE.md` under a `## AWAITING HUMAN REVIEW` section:

```markdown
## AWAITING HUMAN REVIEW

**Reason:** [mandatory trigger or discretionary explanation]
**What to Review:** [specific files or decisions to look at]
**Decision Needed:** [what the human needs to decide or approve]
**Impact of Delay:** [what's blocked until this review completes]
**Recommendation:** [what the CEO thinks should happen]
```

All departments pause work on affected tasks until the review is resolved.
Unaffected tasks can continue.

---

## Error Recovery Protocol

When a department encounters a problem it cannot solve:

1. **Try the obvious fix** — Re-read the brief, check assumptions, verify data
   sources, try the straightforward solution first.
2. **Search for solutions** — Use web search to find relevant examples, case
   studies, templates, or expert advice. Check competitor approaches.
3. **Try an alternative approach** — If the first approach fails, try a different
   strategy. Log both attempts.
4. **Escalate to BLOCKED.md** — If two attempts fail, stop working on this task.
   Write a detailed entry to BLOCKED.md:

   ```markdown
   ## [TIMESTAMP] BLOCKED — [Brief Description]

   **Department:** [which department]
   **Task:** [what was being attempted]
   **Problem:** [exact description of the blocker]
   **Attempted Solutions:**
   1. [What was tried first and why it failed]
   2. [What was tried second and why it failed]
   **Impact:** [What downstream tasks are blocked by this]
   **Suggested Next Steps:** [Ideas for resolution]
   ```

5. **Move to next task** — Do not stall the entire session on one blocker. Pick
   up the next task from INBOX and continue.

---

## Rollback Protocol

When completed work turns out to be wrong — a positioning decision does not
resonate, a campaign underperforms, a pricing model fails, or customer feedback
invalidates an assumption.

### Severity Levels

**Level 1 — Isolated Correction:** The problem is in one department's domain and
does not affect other departments' work.

- The owning department corrects the deliverable
- CEO reviews the correction
- Work continues normally

**Level 2 — Cross-Department Impact:** The problem affects work that other
departments built on top of (e.g., wrong ICP invalidates marketing content
and sales targeting).

- CEO identifies all downstream work that depends on the bad input
- CEO pauses affected departments
- The originating department produces the corrected deliverable
- Downstream departments update their work to reflect the correction
- CEO verifies the entire chain

**Level 3 — Strategic Reversal:** A fundamental decision needs to change (wrong
market, wrong pricing model, wrong product format, wrong channel strategy).

- CEO triggers a mandatory human review
- CEO documents the reversal in DECISIONS.md with full context
- Affected deliverables may be discarded entirely
- Departments restart from the corrected strategic foundation
- Phase may need to restart from an earlier quality gate

### Git-Based Rollback

For any rollback, Git preserves the history of what was tried:

```bash
# Find the last good commit
git log --oneline

# Create a rollback branch
git checkout -b rollback/{description} {good-commit-hash}

# Apply the corrections, then merge back
```

**Never force-push or rewrite history.** Always create a new commit that
supersedes the bad work. This preserves the record of what was tried and
why it was changed — invaluable for future retrospectives.

---

## Dependency Graph

Business operations follow a natural dependency flow. Some work can run in
parallel; other work requires prerequisites.

### Core Dependencies

```
Discovery (Research + ICP)
    |
    v
Positioning (Value Prop + Pricing + GTM Strategy)
    |
    +---------------------------+
    |                           |
    v                           v
Product Build              Marketing Prep
(Deliverable creation)     (Content, landing pages,
    |                       email sequences)
    |                           |
    +---------------------------+
    |
    v
Launch (Outreach begins, product goes live)
    |
    v
First Revenue (Customer acquired, payment received)
    |
    v
Optimize & Scale (Metrics, retros, improvements)
```

### Mermaid Dependency Graph

```mermaid
graph TD
    A[Phase 0: Discovery] --> B[Phase 1: Positioning & Strategy]
    B --> C[Phase 2a: Product Build]
    B --> D[Phase 2b: Marketing Prep]
    B --> E[Phase 2c: Sales Prep]
    B --> F[Phase 2d: Operations Setup]
    C --> G[Phase 3: Launch]
    D --> G
    E --> G
    F --> G
    G --> H[Phase 4: First Revenue]
    H --> I[Phase 5: Optimize & Scale]
    I --> J{Pivot Needed?}
    J -->|Yes| A
    J -->|No| K[Continue Scaling]

    style A fill:#4a90d9,color:#fff
    style B fill:#7b68ee,color:#fff
    style C fill:#f5a623,color:#fff
    style D fill:#f5a623,color:#fff
    style E fill:#f5a623,color:#fff
    style F fill:#f5a623,color:#fff
    style G fill:#e74c3c,color:#fff
    style H fill:#2ecc71,color:#fff
    style I fill:#1abc9c,color:#fff
```

### Parallel Work Opportunities

The CEO identifies parallelization opportunities at the start of each phase.
Common parallel tracks include:

- **Phase 0:** Market research + Competitive analysis can run simultaneously
- **Phase 2:** Product build + Marketing prep + Sales prep + Operations setup
  can all run in parallel (they share the same upstream dependency: positioning)
- **Phase 4+:** Customer success + Sales optimization + Marketing iteration all
  run concurrently
- **Always:** Continuous Improvement Manager operates in parallel with all other
  departments, observing and improving processes

---

## Global Rules

These rules apply to ALL departments at ALL times:

1. **Never edit files you do not own.** Check DEPARTMENTS.md for ownership
   boundaries. If you need a change in another department's domain, request it
   through your OUTBOX.

2. **Always log your work.** If it is not in LOG.md, it did not happen. Every
   meaningful action, decision, and deliverable gets logged.

3. **Always update STATE.md.** At end of every session, no exceptions. The next
   session depends on this for continuity.

4. **Prefer data over guesswork.** When making strategic decisions, cite sources.
   Use web research, competitor analysis, and customer data rather than
   assumptions. Document evidence in RESEARCH.md.

5. **Small commits, clear messages.** Commit frequently with descriptive messages
   that explain what changed and why.

6. **Follow STANDARDS.md.** All deliverables follow project conventions for
   formatting, naming, and quality — no exceptions.

7. **Quality gates are non-negotiable.** A phase is not done until its gate passes.
   Do not skip ahead.

8. **Flag uncertainty early.** If a task is ambiguous, ask for clarification through
   OUTBOX rather than making assumptions that could cascade into wasted work.

9. **Revenue is the scoreboard.** Every department's work should trace back to
   acquiring, retaining, or expanding customer revenue. If a task does not connect
   to revenue, question whether it belongs in the current phase.

10. **Protect the customer's trust.** Never recommend deceptive marketing, fake
    reviews, misleading claims, or aggressive dark patterns. Build a business
    that earns and keeps trust.

---

## Tool Integration — Everything Claude Code (ECC)

This project uses the Everything Claude Code plugin for hooks, skills, and
automated enforcement.

### Hooks (Deterministic — Always Fire)

| Hook               | Trigger                              | Action                                                                                                                    |
| ------------------ | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------- |
| Pre-commit         | Every `git commit`                   | Validates that STATE.md and LOG.md are updated. Blocks commit if stale.                                                   |
| Post-edit          | After Edit/Write on `departments/`   | Auto-formats markdown with consistent heading levels and list styles.                                                     |
| Pre-tool-use       | Before Bash commands                 | Blocks destructive patterns: `rm -rf` (except temp dirs), `git push --force`, `git reset --hard`, unscoped file deletions |
| Session-end (Stop) | When department agent completes      | Reminds to update STATE.md                                                                                                |

Hook scripts live in `.claude/hooks/`. Configuration in `.claude/settings.json`.

### Native Agent Definitions

All 7 departments plus the CEO have native Claude Code `.md` files with YAML frontmatter:

| Agent File                   | Model  | Location                              |
| ---------------------------- | ------ | ------------------------------------- |
| ceo.md                       | Opus   | .claude/agents/ceo/                   |
| strategy-research.md         | Opus   | .claude/agents/strategy-research/     |
| product.md                   | Sonnet | .claude/agents/product/               |
| marketing.md                 | Sonnet | .claude/agents/marketing/             |
| sales-outreach.md            | Sonnet | .claude/agents/sales-outreach/        |
| finance-operations.md        | Sonnet | .claude/agents/finance-operations/    |
| customer-success.md          | Sonnet | .claude/agents/customer-success/      |
| continuous-improvement.md    | Sonnet | .claude/agents/continuous-improvement/ |

### Skills (Invoke with Slash Commands)

| Skill              | Description                                                        |
| ------------------ | ------------------------------------------------------------------ |
| `/discover`        | Run full Discovery phase (research, ICP, competitive analysis)     |
| `/position`        | Run Positioning phase (value prop, pricing, GTM strategy)          |
| `/wave`            | Launch current wave of parallel departments from PHASES.md         |
| `/quality-gate`    | Verify phase milestone gate — reports pass/fail with evidence      |
| `/overnight-spec`  | Interactive overnight business spec writer                         |
| `/review`          | Show pending human reviews with recommendations                   |
| `/retro`           | Run structured retrospective with metrics                          |
| `/status`          | Quick status check (phase, tasks, blockers, revenue metrics)       |
| `/market-research` | Deep market research with source attribution                       |

Skill definitions live in `.claude/skills/`.

### Automated Quality Enforcement

Defined in `.claude/rules/quality-enforcement.md`:

- **Data-backed claims** — Marketing and Sales deliverables must cite sources for
  any market size, growth rate, or competitive claims
- **Consistency review** — Positioning, messaging, and pricing must stay aligned
  across all department outputs
- **Deliverable review** — Before any department marks a task complete, the
  deliverable is checked against acceptance criteria

### Continuous Learning

Defined in `.claude/rules/continuous-learning.md`:

- Session patterns are automatically extracted as ECC instincts
- High-confidence instincts evolve into skills
- Template-level patterns are bridged to OUTBOX as `TEMPLATE_IMPROVEMENT` entries
- The Continuous Improvement Manager captures these during normal OUTBOX scans
  for the retrospective pipeline

---

## Git Branching Strategy

Departments work on isolated branches. No department pushes directly to `main`.

```
main                              <- Production-ready state only
├── develop                       <- Integration branch, departments merge here
│   ├── dept/strategy-research/...<- Strategy & Research branches
│   ├── dept/product/...          <- Product branches
│   ├── dept/marketing/...        <- Marketing branches
│   ├── dept/sales-outreach/...   <- Sales & Outreach branches
│   ├── dept/finance-ops/...      <- Finance & Operations branches
│   ├── dept/customer-success/... <- Customer Success branches
│   └── dept/ci-manager/...       <- Continuous Improvement branches
```

### Branch Naming Convention

```
dept/{department-name}/{phase}-{brief-description}
```

Examples:

- `dept/strategy-research/p0-market-analysis`
- `dept/marketing/p2-landing-page-copy`
- `dept/sales-outreach/p3-initial-prospect-list`
- `dept/finance-ops/p1-pricing-model`

### Branch Rules

1. **Departments create branches from `develop`**, never from `main`.
2. **Departments push to their own branches only.** Marketing never pushes to a
   Sales branch.
3. **The CEO merges department branches into `develop`** after the department marks
   work complete and deliverables pass review.
4. **`develop` merges to `main`** only at phase completion after all quality gates
   pass. The CEO initiates this merge.
5. **Conflicts are resolved by the CEO.** If a merge into `develop` conflicts,
   the CEO resolves it (or assigns it back to the relevant department with
   instructions).
6. **Delete branches after merge.** Keep the branch list clean.
