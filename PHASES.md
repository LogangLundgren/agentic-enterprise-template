# PHASES.md -- Business Lifecycle Phases

> **The CEO reads this file every session to understand what phase the business is in,
> what needs to happen next, and what quality gates must pass before advancing.**

---

## Phase Overview

| Phase | Name | Status | Active Departments | Goal |
|-------|------|--------|--------------------|------|
| 0 | Research & Strategy | NOT STARTED | CEO, Strategy & Research | Deeply understand market, customer, and competition |
| 1 | Product Ready | NOT STARTED | Product, Strategy (advisory) | Core offer exists and is ready to sell |
| 2 | Go-to-Market Prep | NOT STARTED | Marketing, Sales & Outreach, Product, Finance | Build everything needed to start selling |
| 3 | Launch & First Customers | NOT STARTED | Sales & Outreach, Marketing, Customer Success, Finance | Execute outreach, acquire first paying customers |
| 4 | Optimize & Scale | NOT STARTED | All departments | Iterate based on real data, expand what works |
| 5 | Systematize | NOT STARTED | Finance & Operations, Continuous Improvement, All | Create SOPs, automate, prepare for scaling |

---

## Phase 0: Research & Strategy

**Status:** NOT STARTED
**Goal:** Deeply understand the market, competitors, and customer landscape before building or selling anything. Every decision downstream depends on this foundation.

### Active Departments

| Department | Role |
|------------|------|
| CEO / Orchestrator | Coordinates research priorities, reviews outputs, routes to human for approval |
| Strategy & Research | Primary executor -- conducts all research and produces deliverables |

### Deliverables

- [ ] `docs/market-analysis.md` -- Market size, trends, timing, and opportunity assessment
- [ ] `docs/competitive-landscape.md` -- 3+ competitors analyzed with feature/pricing comparison
- [ ] `docs/icp-analysis.md` -- Ideal Customer Profile with demographics, psychographics, pain points, channels
- [ ] `docs/positioning-strategy.md` -- Positioning statement and differentiation pillars
- [ ] `docs/pricing-analysis.md` -- Pricing research with competitor benchmarks and recommended model

### Quality Gate

All criteria must pass before advancing to Phase 1:

- [ ] 3+ direct competitors analyzed with feature comparison and pricing data
- [ ] ICP document includes specific demographics, psychographics, pain points, and buying channels (not generic personas)
- [ ] Positioning statement is differentiated and defensible (not "we're better and cheaper")
- [ ] Pricing analysis includes rationale tied to market evidence and competitor benchmarks
- [ ] All research claims include sources (URLs, report names, dates)
- [ ] Human founder has reviewed and approved the strategic direction
- [ ] Key decisions recorded in DECISIONS.md

### Human Review Required

**Yes -- mandatory.** Before locking strategic direction, the human reviews:
- `docs/market-analysis.md`
- `docs/competitive-landscape.md`
- `docs/icp-analysis.md`
- `docs/positioning-strategy.md`
- `docs/pricing-analysis.md`
- DECISIONS.md entries from this phase

**Decision needed:** Approve strategic direction or request changes before any build work begins.

### Parallel Work Opportunities

Phase 0 is mostly sequential. Strategy & Research must complete its work before other departments can act meaningfully. However:
- CEO can finalize project infrastructure (file structure, templates, configs) while research proceeds
- Product can begin technical feasibility research (not building, just evaluating tools/approaches) if relevant

### Dependencies

- Depends on: `INTAKE.md` being filled out with the project description
- Blocks: Phase 1 (Product cannot build without knowing what to build and for whom)
- Blocks: Phase 2 (Marketing cannot message without positioning and ICP)

---

## Phase 1: Product Ready

**Status:** NOT STARTED
**Goal:** Ensure the core offer exists and is ready to sell. The product does not need to be perfect -- it needs to be real, functional, and demonstrable.

### Active Departments

| Department | Role |
|------------|------|
| Product | Primary executor -- builds the MVP / core deliverable |
| Strategy & Research | Advisory -- available for clarifying questions about market/customer |
| CEO / Orchestrator | Coordinates, reviews product decisions, manages quality gate |

### Deliverables

- [ ] Working MVP or core product (in `src/` or `product/`)
- [ ] `docs/product-specs/requirements.md` -- What was built and why
- [ ] `docs/product-specs/technical-design.md` -- How it was built (architecture, key decisions)
- [ ] Tests passing for core functionality (in `tests/`)
- [ ] Value proposition clearly articulated and tied to ICP pain points
- [ ] At least one differentiator documented and implemented

### Quality Gate

All criteria must pass before advancing to Phase 2:

- [ ] Product is functional and deliverable (a real person can use it or receive it -- not vaporware)
- [ ] Core value proposition is implemented (the main promise is delivered)
- [ ] At least one clear differentiator is documented and present in the product
- [ ] Pricing is attached (from Finance/Strategy work, confirmed by CEO)
- [ ] Tests pass for all core functionality
- [ ] Product can be demoed or described concretely to a prospect
- [ ] Technical decisions recorded in DECISIONS.md

### Human Review Required

**Yes -- recommended.** The human should review the product before go-to-market prep begins:
- Product demo or walkthrough
- Value proposition clarity
- Pricing confirmation

**Decision needed:** Is this ready to sell, or does it need more work?

### Parallel Work Opportunities

- While Product builds, Marketing can begin drafting initial messaging frameworks (based on Phase 0 positioning) -- but final copy waits for product completion
- Finance can begin building the pricing model structure (based on Phase 0 pricing analysis)
- Sales & Outreach can begin researching prospect channels and building qualification criteria

### Dependencies

- Depends on: Phase 0 complete (ICP, positioning, pricing research)
- Blocks: Phase 2 (cannot prepare go-to-market without a product to market)

---

## Phase 2: Go-to-Market Prep

**Status:** NOT STARTED
**Goal:** Build everything needed to start selling -- landing page, outreach templates, email sequences, pricing page, sales scripts. When this phase is done, you are ready to press "go" on outreach.

### Active Departments

| Department | Role |
|------------|------|
| Marketing | Landing page copy, content calendar, email sequences, SEO strategy, brand guidelines |
| Sales & Outreach | Outreach templates, prospect qualification criteria, objection handling, sales scripts |
| Product | Landing page implementation (if software), product screenshots/demos for marketing use |
| Finance & Operations | Finalize pricing model, set up cost tracking |
| CEO / Orchestrator | Coordinates across all active departments, manages quality gate |

### Deliverables

- [ ] `docs/marketing/landing-page-copy.md` -- Complete landing page copy
- [ ] Landing page live (or ready to deploy)
- [ ] `docs/marketing/email-sequences.md` -- At least one email sequence with 3+ touches
- [ ] `docs/marketing/content-calendar.md` -- 4+ weeks of planned content
- [ ] `docs/marketing/brand-guidelines.md` -- Voice, tone, and messaging guardrails
- [ ] `docs/marketing/seo-strategy.md` -- Target keywords and content plan
- [ ] `docs/sales/outreach-templates.md` -- At least 3 outreach templates
- [ ] `docs/sales/objection-handling.md` -- Top 5 objections with responses
- [ ] `docs/sales/prospect-criteria.md` -- Lead scoring rubric
- [ ] `docs/finance/pricing-model.md` -- Final pricing tiers and packaging
- [ ] `docs/finance/cost-tracker.md` -- All costs itemized

### Quality Gate

All criteria must pass before advancing to Phase 3:

- [ ] Landing page copy reviewed and approved by human founder
- [ ] Landing page is live or deploy-ready
- [ ] At least 3 distinct outreach templates exist (not copies of each other)
- [ ] Email sequence has 3+ touches with escalating value
- [ ] Content calendar covers at least 4 weeks
- [ ] Pricing model is finalized with clear tiers and rationale
- [ ] Objection handling covers top 5 anticipated pushbacks
- [ ] Lead scoring rubric exists and is tied to ICP criteria
- [ ] Brand guidelines established so all external messaging is consistent
- [ ] All costs tracked in Finance outputs

### Human Review Required

**Yes -- mandatory.** Before any public-facing material goes live:
- Landing page copy and design
- Pricing page / pricing model
- Brand guidelines
- First outreach templates (human should approve tone and claims)

**Decision needed:** Approve go-to-market materials or request revisions.

### Parallel Work Opportunities

This phase has the most parallelism:
- Marketing (copy, content, email) and Sales (outreach, scripts) can work simultaneously
- Finance (pricing model) can work in parallel with Marketing and Sales
- Product (landing page implementation) depends on Marketing (landing page copy) but can prepare the technical scaffold while copy is being written
- SEO strategy and content calendar can be developed while outreach templates are written

### Dependencies

- Depends on: Phase 1 complete (product exists and is demonstrable)
- Depends on: Phase 0 outputs (ICP, positioning, pricing research) -- these are inputs to all GTM work
- Blocks: Phase 3 (cannot launch outreach without materials)

---

## Phase 3: Launch & First Customers

**Status:** NOT STARTED
**Goal:** Execute outreach, drive traffic, acquire the first paying customers, and test the entire customer journey from awareness through onboarding.

### Active Departments

| Department | Role |
|------------|------|
| Sales & Outreach | Execute outreach campaigns, track responses, qualify leads, prepare founder for calls |
| Marketing | Publish content, drive organic traffic, run email campaigns, manage social presence |
| Customer Success | Onboard first customers, gather initial feedback, create support materials |
| Finance & Operations | Track revenue, update P&L, monitor costs |
| CEO / Orchestrator | Coordinates launch sequence, manages customer conversations, handles escalations |

### Deliverables

- [ ] First outreach batch sent (minimum 20 prospects)
- [ ] First responses received and tracked in `docs/sales/outreach-metrics.md`
- [ ] First customer acquired (paying customer or signed LOI)
- [ ] `docs/customer-success/onboarding-plan.md` -- Onboarding process tested with real customer
- [ ] `docs/customer-success/feedback-analysis.md` -- Initial customer feedback captured
- [ ] `docs/finance/p-and-l.md` -- Revenue and costs updated
- [ ] `docs/sales/outreach-metrics.md` -- Response rates, open rates, conversion rates tracked
- [ ] `support/help-docs/` -- Core help documentation live
- [ ] `support/faqs/` -- Initial FAQ based on real questions

### Quality Gate

All criteria must pass before advancing to Phase 4:

- [ ] At least 1 paying customer (or signed Letter of Intent)
- [ ] Outreach response rate is tracked (even if low -- the data must exist)
- [ ] Customer feedback is captured and documented (not lost in email threads)
- [ ] Onboarding process has been tested with at least one real customer
- [ ] P&L is updated with actual revenue and costs
- [ ] At least one piece of content published (blog post, social, or email)
- [ ] Initial customer feedback synthesized and shared with Product (via OUTBOX)
- [ ] No critical product bugs reported by customers remain unresolved

### Human Review Required

**Yes -- the human is actively involved.** Phase 3 requires the founder's direct participation:
- Founder handles sales conversations and closing
- Founder reviews outreach responses and helps qualify
- Founder may need to personally onboard first customers

The agent system supports the founder with prepared materials, briefs, and follow-up drafts.

### Parallel Work Opportunities

- Sales outreach and Marketing content publishing happen simultaneously
- Customer Success prepares onboarding materials while Sales does outreach (so onboarding is ready when the first customer converts)
- Finance tracks costs and revenue in real-time as activity happens
- Product can begin fixing bugs or making quick improvements based on early feedback

### Dependencies

- Depends on: Phase 2 complete (all GTM materials ready)
- Depends on: Human founder availability (founder must be in the loop for sales conversations)
- Blocks: Phase 4 (cannot optimize without real data from real customers)

---

## Phase 4: Optimize & Scale

**Status:** NOT STARTED
**Goal:** Iterate based on real data from Phase 3. Expand what works, cut what does not, and begin building repeatable systems for growth.

### Active Departments

| Department | Role |
|------------|------|
| All departments active | Every department contributes to optimization |
| Continuous Improvement | Primary driver -- runs retrospective, analyzes metrics, recommends changes |
| Marketing | A/B tests messaging, expands channels that work, cuts underperforming content |
| Sales & Outreach | Refine outreach based on response data, expand prospect lists, improve conversion |
| Product | Iterate on product based on customer feedback, fix pain points, add high-impact features |
| Customer Success | Deepen feedback loops, reduce churn risk, build expansion playbooks |
| Finance & Operations | Update projections with real data, optimize costs, track unit economics |
| Strategy & Research | Revisit ICP and positioning based on real customer data |

### Deliverables

- [ ] `docs/retrospectives/phase-3-retro.md` -- Phase 3 retrospective completed
- [ ] Metrics dashboard operational (aggregated across departments)
- [ ] At least one A/B test running (messaging, outreach template, pricing, or landing page)
- [ ] Expanded channel strategy documented (which channels to invest in, which to drop)
- [ ] Customer feedback loop active and producing regular insights
- [ ] `docs/customer-success/churn-analysis.md` -- Churn risk factors identified
- [ ] `IMPROVEMENTS.md` updated with implemented changes and measured impact
- [ ] ICP refined based on actual customer data (not just research assumptions)

### Quality Gate

All criteria must pass before advancing to Phase 5:

- [ ] 30-day metrics reviewed across all departments (not just vanity metrics)
- [ ] At least one process improved based on data (documented in IMPROVEMENTS.md with before/after)
- [ ] Churn rate tracked (even if sample size is small)
- [ ] Customer feedback loop is active (not a one-time survey)
- [ ] Revenue trend is documented (growing, flat, or declining -- with explanation)
- [ ] At least one underperforming channel or tactic identified and either fixed or cut
- [ ] Phase 3 retrospective completed by Continuous Improvement Manager
- [ ] ICP updated if real customer data differs from original research

### Human Review Required

**Yes -- recommended.** The human should review:
- Phase 3 retrospective and key learnings
- Updated metrics dashboard
- Any strategic pivots (changes to ICP, positioning, or pricing)
- Expansion plans before committing resources

**Decision needed:** Approve optimization direction or redirect strategy.

### Parallel Work Opportunities

Phase 4 is highly parallel -- every department works simultaneously:
- Marketing optimizes while Sales refines outreach
- Product iterates while Customer Success gathers feedback
- Finance updates models while Continuous Improvement analyzes metrics
- Strategy revisits assumptions while everyone else executes

The key coordination point is the retrospective, which should happen first to set priorities for the rest of the phase.

### Dependencies

- Depends on: Phase 3 complete (real customer data exists)
- Depends on: Phase 3 retrospective (Continuous Improvement must analyze before optimization begins)
- Blocks: Phase 5 (cannot systematize what has not been optimized)

---

## Phase 5: Systematize

**Status:** NOT STARTED
**Goal:** Create Standard Operating Procedures for all repeatable processes, automate what can be automated, build delegation playbooks, and prepare the business to run without the founder in every loop.

### Active Departments

| Department | Role |
|------------|------|
| Finance & Operations | Primary driver -- leads SOP creation, automation specs, operational playbooks |
| Continuous Improvement | Runs final retrospective, validates SOPs against actual workflows, measures system health |
| All departments | Each department creates SOPs for their own repeatable processes |
| CEO / Orchestrator | Coordinates SOP creation priority, reviews for completeness, manages quality gate |

### Deliverables

- [ ] `operations/sops/` -- SOPs for all repeatable processes across all departments
- [ ] `operations/workflows/` -- Workflow definitions and automation specifications
- [ ] `operations/tools-inventory.md` -- All tools/services cataloged with costs and owners
- [ ] `docs/finance/revenue-projections.md` -- 90-day financial projections
- [ ] `docs/finance/p-and-l.md` -- Current P&L with accurate data
- [ ] `docs/retrospectives/phase-4-retro.md` -- Phase 4 retrospective completed
- [ ] Delegation playbook (what can be handed off, to whom, with what instructions)
- [ ] `IMPROVEMENTS.md` fully updated with all implemented improvements and their measured impact

### Quality Gate

All criteria must pass for Phase 5 to be considered complete:

- [ ] Every department has at least 1 SOP for its most critical repeatable process
- [ ] P&L is current with actual revenue and cost data
- [ ] 90-day financial projections exist and are based on real trends (not assumptions)
- [ ] All business tools and services are inventoried with costs
- [ ] Phase 4 retrospective is complete
- [ ] At least 3 processes have automation specifications (even if not yet automated)
- [ ] Delegation playbook identifies at least 3 tasks that can be delegated
- [ ] IMPROVEMENTS.md documents the full improvement journey with evidence of impact
- [ ] The founder can read the SOPs and delegation playbook and understand how to run the business with less hands-on involvement

### Human Review Required

**Yes -- mandatory.** Before considering the system "complete":
- SOPs for accuracy and completeness
- Financial projections for reasonableness
- Delegation playbook for practicality
- Overall system health assessment

**Decision needed:** Is the business systematized enough to scale, delegate, or operate more efficiently?

### Parallel Work Opportunities

- Every department writes its own SOPs simultaneously
- Finance builds projections while Continuous Improvement runs the retrospective
- Automation specs can be drafted in parallel with SOP creation
- Delegation playbook can be built as SOPs are completed

### Dependencies

- Depends on: Phase 4 complete (processes optimized before systematizing)
- Depends on: Real operational data from Phases 3-4 (SOPs must reflect reality, not theory)
- This is the final phase -- completion means the system is operational

---

## Phase Advancement Protocol

1. The department completing the final deliverable writes to its OUTBOX that the work is done.
2. The CEO reviews all quality gate criteria for the current phase.
3. If any criteria fail, the CEO routes fix-it tasks to the appropriate department.
4. When all criteria pass, the CEO checks for mandatory human review triggers.
5. If human review is required, the CEO writes an `## AWAITING HUMAN REVIEW` section in STATE.md and all affected work pauses.
6. Once the human approves (or changes are made per human feedback), the CEO advances the phase status in this file.
7. The CEO updates STATE.md with the new phase status and routes Phase N+1 tasks to the appropriate department INBOXes.

**No phase is ever skipped.** If circumstances change and a phase seems unnecessary, the CEO documents the reasoning in DECISIONS.md and the human approves the skip.
