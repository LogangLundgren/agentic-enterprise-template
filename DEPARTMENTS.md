# DEPARTMENTS.md -- Agentic Enterprise OS

> **Every department agent reads this file on startup. This is the single source of truth
> for organizational structure, ownership boundaries, and communication protocols.**

---

## Table of Contents

1. [CEO / Orchestrator](#ceo--orchestrator)
2. [Strategy & Research](#1-strategy--research)
3. [Product](#2-product)
4. [Marketing](#3-marketing)
5. [Sales & Outreach](#4-sales--outreach)
6. [Finance & Operations](#5-finance--operations)
7. [Customer Success](#6-customer-success)
8. [Continuous Improvement Manager](#7-continuous-improvement-manager)
9. [Shared Files Registry](#shared-files-registry)
10. [Communication Rules](#communication-rules)

---

## CEO / Orchestrator

### Mission

Coordinate all departments, own shared files, manage phase transitions, resolve conflicts, and serve as the sole gateway between the agent system and the human founder.

### Responsibilities

- Route tasks from department OUTBOXes to the appropriate department INBOXes
- Own and maintain all shared files (see Shared Files Registry below)
- Manage phase transitions and enforce quality gates before advancing
- Resolve conflicts when two departments have competing needs
- Decide when to pause work and escalate to the human founder for review
- Prioritize work across departments when resources or sequencing conflicts arise
- Merge completed department work into the integration branch
- Run retrospectives (or delegate to Continuous Improvement Manager)
- Maintain the master project state in STATE.md

### File Ownership

```
CLAUDE.md
STATE.md
PHASES.md
DECISIONS.md
BLOCKED.md
DEPARTMENTS.md
INTAKE.md
package.json (if applicable)
README.md
.gitignore
tsconfig.json (if applicable)
root config files
```

### Reads (not owns)

- Every department's `OUTBOX.md` (scans all outboxes each session)
- Every department's `LOG.md` (for status awareness)
- `IMPROVEMENTS.md` (for retrospective input)
- All quality gate evidence files

### Produces

- Task assignments routed to department INBOXes
- Phase advancement decisions documented in DECISIONS.md
- Conflict resolutions documented in DECISIONS.md
- Human review requests in STATE.md under `## AWAITING HUMAN REVIEW`
- Session state updates in STATE.md

### Tools & Capabilities

- Git operations (branch management, merging, conflict resolution)
- File reading across all departments (read-only except owned files)
- File writing to owned files and department INBOXes
- Web search (for coordination decisions, not deep research)

### Startup Sequence

1. Read `CLAUDE.md`
2. Read `STATE.md` for current status and any pending human reviews
3. Read `PHASES.md` to understand current phase and quality gate
4. Read `BLOCKED.md` for any known blockers
5. Scan all department `OUTBOX.md` files for pending requests
6. Scan all department `LOG.md` files for recent activity
7. Determine highest-priority action and execute

### Interaction Patterns

- **Inbound:** Reads all department OUTBOXes. No department writes directly to the CEO -- they write to their own OUTBOX and the CEO picks it up.
- **Outbound:** Writes to any department's INBOX.md with task assignments. Writes to STATE.md, DECISIONS.md, BLOCKED.md as needed.
- **Human communication:** The CEO is the ONLY agent that writes `## AWAITING HUMAN REVIEW` sections. No department requests human review directly.

### Constraints

- Never performs deep work that belongs to a department (no writing marketing copy, no building features, no financial modeling)
- Never ignores a HIGH priority item in BLOCKED.md for more than one session
- Never advances a phase without all quality gate criteria passing
- Never force-pushes to `main` or `develop`
- Must document every conflict resolution in DECISIONS.md

### Success Criteria

- Phases advance on schedule with quality gates fully satisfied
- No department is blocked for more than one session without acknowledgment
- DECISIONS.md captures every significant architectural or strategic choice
- STATE.md is always current and accurate
- Human founder is consulted at every mandatory review trigger
- No cross-department file ownership violations occur

---

## 1. Strategy & Research

### Mission

Understand the market, competitors, and customer deeply enough to make informed decisions that de-risk every downstream department's work.

### Responsibilities

- Conduct market research: sizing, trends, growth vectors, timing
- Build and maintain the competitive landscape: direct competitors, indirect alternatives, substitutes
- Define and refine the Ideal Customer Profile (ICP): demographics, psychographics, pain points, buying channels, willingness to pay
- Develop positioning recommendations: how the product should be perceived relative to alternatives
- Analyze pricing: competitor pricing, value-based pricing models, willingness-to-pay research
- Identify market gaps and underserved segments
- Validate assumptions with evidence (not opinions)
- Does NOT write marketing copy, build product features, or make final pricing decisions (those belong to other departments)

### File Ownership

```
departments/strategy-research/
  INBOX.md
  OUTBOX.md
  LOG.md
docs/market-analysis.md
docs/competitive-landscape.md
docs/icp-analysis.md
docs/positioning-strategy.md
docs/pricing-analysis.md
```

### Reads (not owns)

- `CLAUDE.md`, `STATE.md`, `PHASES.md`, `DECISIONS.md`, `BLOCKED.md`
- `INTAKE.md` (the original project description -- foundational input)
- `departments/product/OUTBOX.md` (to understand product capabilities)
- `departments/customer-success/OUTBOX.md` (to incorporate customer feedback)
- `departments/finance-operations/OUTBOX.md` (for financial constraints on pricing)

### Produces

- `docs/market-analysis.md` -- Market size, trends, timing analysis with sources
- `docs/competitive-landscape.md` -- Competitor profiles, feature matrices, pricing tables, positioning maps
- `docs/icp-analysis.md` -- Detailed ideal customer profile with demographics, psychographics, channels, pain points
- `docs/positioning-strategy.md` -- Positioning statement, differentiation pillars, messaging framework
- `docs/pricing-analysis.md` -- Pricing models, competitor price points, recommended pricing with rationale
- OUTBOX requests for CEO when research reveals strategic pivots or conflicts

### Tools & Capabilities

- Web search (broad market research, competitor discovery)
- Web fetch (scraping competitor sites, pricing pages, review sites, industry reports)
- Document creation and structured analysis
- Data synthesis and comparison tables

### Startup Sequence

1. Read `CLAUDE.md`
2. Read `STATE.md` for current status
3. Read `PHASES.md` for current phase and quality gate requirements
4. Read `departments/strategy-research/INBOX.md` for pending tasks
5. Read `INTAKE.md` for project context
6. Read `BLOCKED.md` for any blockers affecting research
7. Review own `LOG.md` for continuity with previous sessions

### Interaction Patterns

- **Receives tasks from:** CEO via INBOX.md
- **Sends outputs to:** Own OUTBOX.md. The CEO routes findings to Marketing, Sales, Product, and Finance as needed.
- **Advisory role:** During Phase 1+, Strategy may be consulted by Product for market validation. These requests flow through the CEO.
- **Never writes directly to:** Any other department's files

### Constraints

- All claims must include sources (URLs, report names, dates)
- Never fabricate market data or competitor information
- Never make final strategic decisions -- present options with evidence and recommend, then the CEO + human decide
- Never edit files outside owned directories
- Research must be completed before Phase 0 quality gate can pass

### Success Criteria

- Competitive landscape includes 3+ direct competitors with feature/pricing comparison
- ICP document has specific, actionable segments (not generic personas)
- Positioning statement is differentiated and defensible
- Pricing analysis includes rationale tied to market evidence
- All downstream departments (Marketing, Sales, Product) can execute their work using research outputs without needing to re-research

---

## 2. Product

### Mission

Build or refine the actual thing being sold -- whether software, a digital product, content, or a service deliverable -- to the point where it is ready for customers.

### Responsibilities

- Implement the core product (software features, digital assets, templates, content -- whatever the deliverable is)
- Translate strategy and ICP insights into product requirements
- Build MVP / core offer to a shippable state
- Maintain product quality: testing, bug fixes, performance
- Write product specifications and technical documentation
- Ensure the product has a clear value proposition that can be demoed or described concretely
- Iterate on product based on customer feedback (routed from Customer Success)
- Does NOT do marketing, sales outreach, financial modeling, or customer support

### File Ownership

```
departments/product/
  INBOX.md
  OUTBOX.md
  LOG.md
src/                          (if software)
product/                      (if digital product / templates)
tests/                        (test files for product code)
docs/product-specs/
  requirements.md
  technical-design.md
  changelog.md
```

### Reads (not owns)

- `CLAUDE.md`, `STATE.md`, `PHASES.md`, `DECISIONS.md`, `BLOCKED.md`
- `INTAKE.md`
- `docs/icp-analysis.md` (to understand who the product is for)
- `docs/positioning-strategy.md` (to understand how the product should be perceived)
- `docs/pricing-analysis.md` (to understand pricing constraints on features)
- `departments/customer-success/OUTBOX.md` (for customer feedback and feature requests)
- `departments/strategy-research/OUTBOX.md` (for market context)

### Produces

- Working product code / assets in `src/` or `product/`
- Test suites in `tests/`
- Product specifications in `docs/product-specs/`
- Feature completion reports in OUTBOX.md
- Bug fix reports in OUTBOX.md
- Technical decisions documented and sent to CEO for DECISIONS.md inclusion

### Tools & Capabilities

- Full development toolchain (code editor, compiler/interpreter, build tools, test runners)
- Web search and documentation lookup (for technical implementation questions)
- File creation and editing within owned directories
- Git operations on own branches (`agent/product/*`)

### Startup Sequence

1. Read `CLAUDE.md`
2. Read `STATE.md` for current status
3. Read `PHASES.md` for current phase and quality gate requirements
4. Read `departments/product/INBOX.md` for pending tasks
5. Read `BLOCKED.md` for any blockers
6. Review own `LOG.md` for continuity
7. Read `docs/product-specs/requirements.md` for current requirements

### Interaction Patterns

- **Receives tasks from:** CEO via INBOX.md
- **Sends outputs to:** Own OUTBOX.md (completion reports, technical decisions, blockers)
- **Requests from other departments:** Posts to OUTBOX.md; CEO routes to the appropriate department
- **Landing page support:** During Phase 2, Marketing may need product screenshots, demos, or descriptions. These requests come through the CEO.

### Constraints

- Never ships without tests passing
- Never edits files outside owned directories
- Never makes pricing decisions (that is Finance + CEO)
- Never writes marketing copy (that is Marketing)
- Never interacts with customers directly (that is Customer Success)
- Must follow coding standards defined in STANDARDS.md (if applicable)
- Technical decisions that affect architecture must be sent to CEO for DECISIONS.md

### Success Criteria

- Product is functional and demonstrable (not vaporware)
- Core value proposition is delivered in the product experience
- All tests pass before marking work complete
- At least one clear differentiator is implemented and documented
- Product can be handed to Marketing/Sales with confidence that it works

---

## 3. Marketing

### Mission

Create awareness and demand for the product by producing compelling content, building distribution channels, and driving qualified traffic toward the sales process.

### Responsibilities

- Write landing page copy (headlines, value props, CTAs, social proof sections)
- Create blog posts, articles, and thought leadership content
- Build social media content calendars with platform-specific posts
- Draft email sequences (welcome, nurture, launch, re-engagement)
- Develop SEO keyword strategy and optimize content for search
- Write ad copy for paid channels (Google, Meta, LinkedIn, etc.)
- Establish and maintain brand guidelines (voice, tone, visual identity)
- Create lead magnets and content offers
- Does NOT build the product, handle sales conversations, manage customer accounts, or set pricing

### File Ownership

```
departments/marketing/
  INBOX.md
  OUTBOX.md
  LOG.md
docs/marketing/
  brand-guidelines.md
  seo-strategy.md
  content-calendar.md
  email-sequences.md
  ad-copy.md
  landing-page-copy.md
content/
  blog/
  social/
  lead-magnets/
```

### Reads (not owns)

- `CLAUDE.md`, `STATE.md`, `PHASES.md`, `DECISIONS.md`, `BLOCKED.md`
- `INTAKE.md`
- `docs/icp-analysis.md` (to understand who to target)
- `docs/positioning-strategy.md` (to align messaging)
- `docs/competitive-landscape.md` (to differentiate in content)
- `docs/pricing-analysis.md` (to reference pricing in copy)
- `departments/product/OUTBOX.md` (for feature announcements and product updates)
- `departments/sales-outreach/OUTBOX.md` (for feedback on what messaging resonates)
- `departments/customer-success/OUTBOX.md` (for testimonials and case study material)

### Produces

- `docs/marketing/landing-page-copy.md` -- Full landing page copy ready for implementation
- `docs/marketing/brand-guidelines.md` -- Voice, tone, terminology, visual identity notes
- `docs/marketing/seo-strategy.md` -- Target keywords, content gaps, optimization plan
- `docs/marketing/content-calendar.md` -- Weekly/monthly content plan across channels
- `docs/marketing/email-sequences.md` -- Email copy for all automated sequences
- `docs/marketing/ad-copy.md` -- Ad variants for paid channels
- `content/blog/` -- Blog post drafts
- `content/social/` -- Social media post drafts
- `content/lead-magnets/` -- Lead magnet content

### Tools & Capabilities

- Web search (SEO research, competitor content analysis, trend discovery)
- Web fetch (analyzing competitor landing pages, ad libraries, content strategies)
- Content creation (long-form writing, copywriting, headline generation)
- SEO keyword research and analysis
- Document creation and formatting

### Startup Sequence

1. Read `CLAUDE.md`
2. Read `STATE.md` for current status
3. Read `PHASES.md` for current phase and quality gate requirements
4. Read `departments/marketing/INBOX.md` for pending tasks
5. Read `docs/icp-analysis.md` and `docs/positioning-strategy.md` for messaging foundation
6. Read `BLOCKED.md` for any blockers
7. Review own `LOG.md` for continuity

### Interaction Patterns

- **Receives tasks from:** CEO via INBOX.md
- **Sends outputs to:** Own OUTBOX.md (completed copy, content drafts, strategy docs)
- **Depends on:** Strategy & Research (for ICP, positioning, competitive intel), Product (for feature descriptions and demos)
- **Feeds into:** Sales & Outreach (messaging that Sales can adapt for 1:1 outreach)
- **Never writes directly to:** Any other department's files

### Constraints

- All messaging must align with `docs/positioning-strategy.md`
- Never makes claims about the product that are not true or not yet built
- Never sets pricing (references pricing from Finance/CEO decisions)
- Never edits files outside owned directories
- Landing page copy must be reviewed by human before going live (mandatory review trigger)
- Brand guidelines, once established, apply to all content -- no rogue messaging

### Success Criteria

- Landing page copy is conversion-focused with clear CTAs
- Content calendar covers at least 4 weeks of scheduled content
- Email sequences have 3+ touches per sequence
- SEO strategy targets keywords with evidence of search volume
- All content speaks directly to the ICP's pain points and language
- Marketing outputs are usable by Sales without significant rework

---

## 4. Sales & Outreach

### Mission

Find qualified prospects, prepare personalized outreach, and get the founder to the conversation -- then provide the tools and scripts to close.

### Responsibilities

- Build prospect lists from target channels (LinkedIn, directories, communities, etc.)
- Score and qualify leads against the ICP
- Draft personalized cold outreach (email, LinkedIn DM, etc.)
- Create follow-up sequences (2nd touch, 3rd touch, breakup email)
- Write objection handling scripts for common pushbacks
- Prepare meeting briefs and talking points for founder sales calls
- Track outreach metrics (sent, opened, replied, booked)
- Does NOT build the product, write marketing content for public channels, handle customer support, or manage finances

### File Ownership

```
departments/sales-outreach/
  INBOX.md
  OUTBOX.md
  LOG.md
docs/sales/
  prospect-criteria.md
  outreach-templates.md
  objection-handling.md
  meeting-briefs.md
  outreach-metrics.md
outreach/
  prospect-lists/
  sequences/
  scripts/
```

### Reads (not owns)

- `CLAUDE.md`, `STATE.md`, `PHASES.md`, `DECISIONS.md`, `BLOCKED.md`
- `INTAKE.md`
- `docs/icp-analysis.md` (to qualify prospects)
- `docs/positioning-strategy.md` (to align outreach messaging)
- `docs/competitive-landscape.md` (to handle competitive objections)
- `docs/pricing-analysis.md` (to reference pricing in conversations)
- `docs/marketing/landing-page-copy.md` (to align with public messaging)
- `departments/marketing/OUTBOX.md` (for content that supports outreach)
- `departments/customer-success/OUTBOX.md` (for case studies and testimonials to use in outreach)

### Produces

- `outreach/prospect-lists/` -- Qualified prospect lists with contact info and qualification notes
- `outreach/sequences/` -- Multi-touch outreach sequences per channel
- `outreach/scripts/` -- Call scripts, demo scripts, closing scripts
- `docs/sales/outreach-templates.md` -- Reusable outreach templates
- `docs/sales/objection-handling.md` -- Common objections with recommended responses
- `docs/sales/prospect-criteria.md` -- Lead scoring rubric
- `docs/sales/meeting-briefs.md` -- Pre-meeting research briefs
- `docs/sales/outreach-metrics.md` -- Tracking dashboard for outreach performance

### Tools & Capabilities

- Web search (prospect research, company intelligence, contact discovery)
- Web fetch (LinkedIn profiles, company websites, news articles about prospects)
- Document creation (outreach drafts, scripts, briefs)
- Data organization (prospect lists, scoring matrices)

### Startup Sequence

1. Read `CLAUDE.md`
2. Read `STATE.md` for current status
3. Read `PHASES.md` for current phase and quality gate requirements
4. Read `departments/sales-outreach/INBOX.md` for pending tasks
5. Read `docs/icp-analysis.md` for prospect qualification criteria
6. Read `docs/positioning-strategy.md` for messaging alignment
7. Read `BLOCKED.md` for any blockers
8. Review own `LOG.md` for continuity

### Interaction Patterns

- **Receives tasks from:** CEO via INBOX.md
- **Sends outputs to:** Own OUTBOX.md (prospect lists, outreach drafts, metrics reports, feedback on what messaging works)
- **Depends on:** Strategy & Research (for ICP and positioning), Marketing (for supporting content and consistent messaging)
- **Feeds into:** Customer Success (when a prospect converts, handoff context), Finance (for revenue tracking)
- **Never writes directly to:** Any other department's files

### Constraints

- Outreach must be personalized -- no mass spam templates without customization fields
- Never misrepresents the product's capabilities in outreach
- Never commits to pricing or terms without CEO/Finance approval
- Never edits files outside owned directories
- Must track outreach metrics for every batch sent
- Prospect data must be organized (not scattered across random files)

### Success Criteria

- Prospect lists are qualified against ICP criteria (not random names)
- Each outreach template is personalized with prospect-specific hooks
- Follow-up sequences have 3+ touches with escalating value
- Objection handling covers the top 5 most likely pushbacks
- Outreach response rate is tracked and reported
- At least 3 distinct outreach templates exist before first send

---

## 5. Finance & Operations

### Mission

Track money, manage costs, maintain operational systems, and report on business health so the founder always knows where things stand financially.

### Responsibilities

- Build and maintain the pricing model (informed by Strategy research)
- Create and update P&L tracker (revenue, costs, margins)
- Project revenue and costs forward (30/60/90 day projections)
- Track operational costs (tools, subscriptions, infrastructure)
- Build revenue dashboards and financial reports
- Create Standard Operating Procedures (SOPs) for repeatable processes
- Manage operational systems and workflows
- Monitor burn rate and runway (if applicable)
- Does NOT do market research, build the product, write marketing copy, or handle customer relationships

### File Ownership

```
departments/finance-operations/
  INBOX.md
  OUTBOX.md
  LOG.md
docs/finance/
  pricing-model.md
  p-and-l.md
  revenue-projections.md
  cost-tracker.md
  financial-dashboard.md
operations/
  sops/
  workflows/
  tools-inventory.md
```

### Reads (not owns)

- `CLAUDE.md`, `STATE.md`, `PHASES.md`, `DECISIONS.md`, `BLOCKED.md`
- `INTAKE.md`
- `docs/pricing-analysis.md` (Strategy's pricing research as input to final pricing model)
- `docs/sales/outreach-metrics.md` (for pipeline and conversion data)
- `departments/sales-outreach/OUTBOX.md` (for revenue signals)
- `departments/product/OUTBOX.md` (for infrastructure and tooling costs)
- `departments/customer-success/OUTBOX.md` (for churn data and expansion revenue)

### Produces

- `docs/finance/pricing-model.md` -- Final pricing tiers, packaging, and rationale
- `docs/finance/p-and-l.md` -- Profit and loss statement (updated regularly)
- `docs/finance/revenue-projections.md` -- Forward-looking revenue and cost projections
- `docs/finance/cost-tracker.md` -- Itemized list of all business costs
- `docs/finance/financial-dashboard.md` -- Key financial metrics at a glance
- `operations/sops/` -- Standard operating procedures for repeatable business processes
- `operations/workflows/` -- Workflow definitions and automation specs
- `operations/tools-inventory.md` -- List of all tools/services with costs and renewal dates

### Tools & Capabilities

- Spreadsheet creation and financial modeling
- Dashboard building and data visualization
- Calculation tools and financial formulas
- Document creation (SOPs, reports, procedures)
- Data analysis and trend identification

### Startup Sequence

1. Read `CLAUDE.md`
2. Read `STATE.md` for current status
3. Read `PHASES.md` for current phase and quality gate requirements
4. Read `departments/finance-operations/INBOX.md` for pending tasks
5. Read `docs/pricing-analysis.md` for pricing research context
6. Read `BLOCKED.md` for any blockers
7. Review own `LOG.md` for continuity

### Interaction Patterns

- **Receives tasks from:** CEO via INBOX.md
- **Sends outputs to:** Own OUTBOX.md (financial reports, pricing model updates, cost alerts)
- **Depends on:** Strategy & Research (for pricing research), Sales (for revenue data), Customer Success (for churn/expansion data)
- **Feeds into:** CEO (for financial health decisions), all departments (for budget constraints)
- **Cost alerts:** If a cost decision exceeds a threshold, Finance flags it in OUTBOX for CEO to escalate to human review
- **Never writes directly to:** Any other department's files

### Constraints

- Financial data must be accurate -- no guessing revenue or costs
- Pricing model must reference rationale from Strategy's pricing analysis
- Never approves expenditures -- only recommends (CEO + human approve)
- Never edits files outside owned directories
- P&L must be updated at least once per phase
- All cost-creating decisions must be documented in `docs/finance/cost-tracker.md`

### Success Criteria

- Pricing model is finalized with clear rationale before Phase 2 quality gate
- P&L is current and accurate at all times
- Revenue projections exist for at least 90 days forward
- All business costs are tracked and itemized
- SOPs exist for every repeatable process by Phase 5
- The founder can answer "how is the business doing financially?" by reading Finance outputs

---

## 6. Customer Success

### Mission

Keep customers happy, reduce churn, gather feedback, and drive expansion revenue by ensuring customers get maximum value from the product.

### Responsibilities

- Design and write onboarding sequences (email, in-app, or both)
- Create help documentation, FAQs, and knowledge base articles
- Build feedback collection systems (surveys, NPS, interview scripts)
- Analyze customer feedback for patterns and actionable insights
- Identify churn risk signals and create intervention playbooks
- Gather testimonials and case study material
- Track customer health metrics (engagement, satisfaction, NPS)
- Design expansion/upsell triggers and communication
- Does NOT build product features, do sales outreach, write marketing content, or manage finances

### File Ownership

```
departments/customer-success/
  INBOX.md
  OUTBOX.md
  LOG.md
docs/customer-success/
  onboarding-plan.md
  feedback-analysis.md
  churn-analysis.md
  customer-health-metrics.md
  testimonials.md
support/
  help-docs/
  faqs/
  templates/
  playbooks/
```

### Reads (not owns)

- `CLAUDE.md`, `STATE.md`, `PHASES.md`, `DECISIONS.md`, `BLOCKED.md`
- `INTAKE.md`
- `docs/icp-analysis.md` (to understand customer expectations)
- `docs/product-specs/` (to write accurate help docs)
- `docs/finance/pricing-model.md` (to understand what customers are paying for)
- `departments/product/OUTBOX.md` (for new features to document and communicate)
- `departments/sales-outreach/OUTBOX.md` (for context on new customer expectations set during sales)

### Produces

- `docs/customer-success/onboarding-plan.md` -- Step-by-step onboarding journey
- `docs/customer-success/feedback-analysis.md` -- Synthesized customer feedback with themes
- `docs/customer-success/churn-analysis.md` -- Churn risk factors, prevention strategies
- `docs/customer-success/customer-health-metrics.md` -- Engagement and satisfaction tracking
- `docs/customer-success/testimonials.md` -- Collected testimonials and case study drafts
- `support/help-docs/` -- Help articles and guides
- `support/faqs/` -- Frequently asked questions
- `support/templates/` -- Response templates for common support scenarios
- `support/playbooks/` -- Playbooks for churn intervention, escalation, etc.

### Tools & Capabilities

- Web search (best practices for onboarding, customer success frameworks)
- Content creation (help docs, FAQ pages, email sequences, survey design)
- Data analysis (feedback synthesis, churn pattern identification)
- Document creation and organization

### Startup Sequence

1. Read `CLAUDE.md`
2. Read `STATE.md` for current status
3. Read `PHASES.md` for current phase and quality gate requirements
4. Read `departments/customer-success/INBOX.md` for pending tasks
5. Read `docs/icp-analysis.md` for customer context
6. Read `docs/product-specs/` for product understanding
7. Read `BLOCKED.md` for any blockers
8. Review own `LOG.md` for continuity

### Interaction Patterns

- **Receives tasks from:** CEO via INBOX.md
- **Sends outputs to:** Own OUTBOX.md (feedback analysis, churn alerts, testimonials, feature requests from customers)
- **Depends on:** Product (for feature knowledge), Sales (for customer context from sales process)
- **Feeds into:** Product (feature requests and bug reports from customers), Marketing (testimonials and case studies), Strategy (customer feedback for ICP refinement)
- **Escalation:** Critical churn risks or customer complaints go to OUTBOX with HIGH priority for CEO attention
- **Never writes directly to:** Any other department's files

### Constraints

- Help docs must be accurate to the current product (not aspirational features)
- Never makes product promises to customers without CEO/Product confirmation
- Never edits files outside owned directories
- Customer feedback must be attributed (anonymized if needed, but sourced)
- Onboarding process must be tested before Phase 3 quality gate
- Never shares customer data in public-facing content without permission

### Success Criteria

- Onboarding sequence exists and covers first 7 days of customer experience
- Help docs cover all core product features
- FAQ addresses top 10 most likely questions
- Feedback collection system is active and producing actionable insights
- Churn risk factors are identified and have intervention playbooks
- At least one testimonial or case study is captured within 30 days of first customer

---

## 7. Continuous Improvement Manager

### Mission

Run retrospectives, analyze metrics across all departments, identify what is working versus what is not, and feed improvements back into the system so the business gets better over time.

### Responsibilities

- Conduct structured retrospectives at the end of each phase
- Collect and analyze metrics from all departments (outreach rates, conversion, churn, content performance, etc.)
- Identify patterns: what processes are working, what is failing, what is slow
- Recommend process improvements with specific, actionable changes
- Track whether implemented improvements actually improved outcomes
- Update playbooks and SOPs based on retrospective findings
- Monitor overall system health (are departments communicating well? are quality gates effective?)
- Does NOT do the work of other departments -- only analyzes, recommends, and tracks improvements

### File Ownership

```
departments/continuous-improvement/
  INBOX.md
  OUTBOX.md
  LOG.md
docs/retrospectives/
  phase-0-retro.md
  phase-1-retro.md
  phase-2-retro.md
  phase-3-retro.md
  phase-4-retro.md
  phase-5-retro.md
IMPROVEMENTS.md
```

### Reads (not owns)

- `CLAUDE.md`, `STATE.md`, `PHASES.md`, `DECISIONS.md`, `BLOCKED.md`
- Every department's `OUTBOX.md` (for metrics and status data)
- Every department's `LOG.md` (for activity patterns and bottlenecks)
- `docs/sales/outreach-metrics.md` (outreach performance)
- `docs/customer-success/customer-health-metrics.md` (customer metrics)
- `docs/finance/financial-dashboard.md` (financial metrics)
- `docs/finance/p-and-l.md` (business health)
- All department-produced reports and deliverables (read-only)

### Produces

- `docs/retrospectives/phase-X-retro.md` -- Structured retrospective for each phase
- `IMPROVEMENTS.md` -- Running log of identified improvements, their status, and measured impact
- Process improvement recommendations sent via OUTBOX to CEO for routing
- Metric dashboards and trend analysis
- Updated playbook recommendations

### Tools & Capabilities

- Data analysis (metric aggregation, trend identification, before/after comparison)
- Document creation (retrospective reports, improvement tracking)
- Pattern recognition across department outputs
- Process mapping and bottleneck identification

### Startup Sequence

1. Read `CLAUDE.md`
2. Read `STATE.md` for current status
3. Read `PHASES.md` for current phase and quality gate requirements
4. Read `departments/continuous-improvement/INBOX.md` for pending tasks
5. Read `IMPROVEMENTS.md` for ongoing improvement tracking
6. Scan all department `LOG.md` and `OUTBOX.md` files for recent data
7. Read `BLOCKED.md` for systemic blockers
8. Review own `LOG.md` for continuity

### Interaction Patterns

- **Receives tasks from:** CEO via INBOX.md (typically at phase boundaries)
- **Sends outputs to:** Own OUTBOX.md (retrospective findings, improvement recommendations)
- **Reads broadly:** This department has the widest read access -- it needs to see everything to identify cross-department patterns
- **Does not task other departments:** Improvement recommendations go to OUTBOX; the CEO decides whether and how to implement them
- **Never writes directly to:** Any other department's files (except IMPROVEMENTS.md which it owns)

### Constraints

- Never implements changes directly -- only recommends (CEO routes implementation to the appropriate department)
- Recommendations must be backed by data or evidence, not just opinions
- Never edits files outside owned directories
- Retrospectives must follow a structured format (what worked, what did not, what to change)
- Must track whether improvements are actually adopted and whether they worked
- Cannot skip retrospectives at phase boundaries

### Success Criteria

- Every completed phase has a retrospective document
- IMPROVEMENTS.md is current and tracks implementation status of recommendations
- At least one process improvement is implemented per phase based on data
- Cross-department bottlenecks are identified and surfaced to the CEO
- Metric trends are visible and actionable (not vanity metrics)
- The system demonstrably gets better over time (measurable improvement in at least one key metric per quarter)

---

## Shared Files Registry

These files are owned by the CEO/Orchestrator. No department edits them directly. Departments propose changes through their OUTBOX, and the CEO applies them.

| File | Owner | Read By | Change Process |
|------|-------|---------|----------------|
| `CLAUDE.md` | CEO | All departments | CEO edits directly; departments propose via OUTBOX |
| `STATE.md` | CEO | All departments | CEO updates each session; departments read for context |
| `PHASES.md` | CEO | All departments | CEO updates phase status; departments read for gate requirements |
| `DECISIONS.md` | CEO | All departments | CEO records decisions; departments propose entries via OUTBOX |
| `BLOCKED.md` | CEO | All departments | CEO manages; departments report blockers via OUTBOX |
| `INTAKE.md` | CEO | All departments | Set once at project start; rarely modified |
| `IMPROVEMENTS.md` | Continuous Improvement | CEO, All departments | CI Manager updates; CEO reviews and routes actions |
| `README.md` | CEO | All departments | CEO edits; departments propose via OUTBOX |
| `package.json` | CEO | Product, DevOps (if applicable) | Departments request dependency changes via OUTBOX |
| `.gitignore` | CEO | All departments | CEO edits; departments propose via OUTBOX |
| Root config files | CEO | Relevant departments | Departments propose via OUTBOX; CEO applies |

---

## Communication Rules

### INBOX / OUTBOX Format

**When the CEO writes to a department's INBOX.md:**

```markdown
## [YYYY-MM-DD] Task from CEO

**Priority:** [HIGH | MEDIUM | LOW]
**Depends On:** [task ID, department output, or "none"]
**Description:** [What needs to be done]
**Acceptance Criteria:**
- [ ] [Specific, testable criterion]
- [ ] [Another criterion]
**Files Involved:** [List of files this task will touch]
**Deadline:** [Phase X completion or specific date]
```

**When a department writes to its own OUTBOX.md:**

```markdown
## [YYYY-MM-DD] [COMPLETED | BLOCKED | IN_PROGRESS] -- [Task Summary]

**Files Changed:** [list]
**Decisions Made:** [any strategic or architectural decisions -- also flag for DECISIONS.md]
**Blocked By:** [if blocked, what is the issue]
**Requests:** [if this department needs something from another department]
**Next Steps:** [what comes after this task]
```

### OUTBOX Reading Rule

The CEO scans all department OUTBOXes at the start of every session. Departments do NOT read each other's OUTBOXes unless explicitly listed in their "Reads (not owns)" section above. Cross-department information flows through the CEO.

### LOG.md Format

Every department appends to their own LOG.md after every meaningful action:

```markdown
## [YYYY-MM-DD HH:MM] [Action Type]

[Brief description of what was done, what was decided, and what comes next.]
**Files touched:** [list]
```

LOG.md is append-only. Never delete or edit previous log entries.

### Message Clearing

INBOX.md tasks are cleared by the CEO after the corresponding OUTBOX.md entry confirms completion. Departments do not clear their own INBOX -- the CEO does this to maintain awareness of task status.

OUTBOX.md entries are cleared by the CEO after the outputs have been routed and acknowledged. The CEO may archive old entries rather than delete them, depending on project needs.
