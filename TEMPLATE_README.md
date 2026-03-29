# Agentic Enterprise OS

> Run your business with AI departments. You make the decisions. They do the work.

---

## What Is This?

Agentic Enterprise OS is a template for running business operations through coordinated AI agents using [Claude Code](https://docs.anthropic.com/en/docs/claude-code). It gives you seven AI-powered departments — Strategy, Product, Marketing, Sales, Finance, Customer Success, and Continuous Improvement — all coordinated by a CEO/Orchestrator agent that keeps everything aligned.

This is not a chatbot. It is a structured operating system where AI departments produce real deliverables: market research, positioning documents, outreach sequences, pricing models, help documentation, and more. Every department has its own inbox, outbox, and log. The CEO reads everything, routes tasks, and resolves conflicts. The human founder reviews and approves.

---

## Who Is This For?

- **Solo founders** who need to operate like a team of seven but have a team of one
- **Small teams** (1-3 people) who want AI to handle execution across departments
- **Bootstrappers** who cannot afford to hire specialists for every function yet
- **Anyone using Claude Code** who wants a structured framework for business operations, not just coding

This template works for SaaS, services, agencies, info products, marketplaces, and physical products. You fill in an intake form describing your business, and the departments adapt to your context.

---

## How It Works

The system operates on three principles:

1. **AI does the execution.** Departments research markets, draft outreach, build pricing models, write help docs, and produce deliverables autonomously.
2. **The human makes the decisions.** No outreach is sent, no money is spent, and no strategy is locked without the founder's explicit approval. The CEO agent pauses and flags you at every decision point.
3. **Structured communication prevents chaos.** Departments never edit each other's files. All coordination flows through the CEO via a file-based INBOX/OUTBOX protocol, so work stays organized even across many sessions.

### Session Workflow

Each Claude Code session follows a consistent pattern:

1. The agent reads `CLAUDE.md` (the master brain) and `STATE.md` (where things left off)
2. It checks its INBOX for pending tasks
3. It works on the highest-priority task, logging progress to LOG.md
4. When done, it writes results to OUTBOX.md
5. At session end, it updates STATE.md for the next session

You can run one department at a time or use Claude Code's agent system to coordinate multiple departments in parallel.

---

## The 7 Departments

| Department | What It Does |
|---|---|
| **Strategy & Research** | Market analysis, competitive landscape, ideal customer profile (ICP), positioning, and strategic direction. Produces RESEARCH.md and foundational documents that every other department builds on. |
| **Product** | Defines, builds, and iterates on whatever you sell — software, service packages, courses, templates, physical products. Owns specs, features, and quality. |
| **Marketing** | Creates awareness and demand. Content strategy, SEO, social media, email campaigns, landing pages, ad copy, and brand voice. Generates qualified attention for Sales to convert. |
| **Sales & Outreach** | Converts attention into revenue. Prospect research, lead qualification, outreach sequences, follow-up cadences, objection handling, and deal tracking. |
| **Finance & Operations** | Keeps the business viable. Pricing strategy, cost tracking, P&L statements, cash flow projections, SOPs, vendor management, and compliance. |
| **Customer Success** | Retains and expands revenue. Onboarding flows, help documentation, satisfaction surveys, churn analysis, upsell identification, and feedback routing back to Product. |
| **Continuous Improvement** | Makes the machine better over time. Retrospectives, department KPIs, process bottleneck identification, workflow improvements, and template-level enhancements. |

The **CEO / Orchestrator** sits above all departments. It reads every OUTBOX, routes every task, resolves conflicts, manages phases, and decides when to pause for human review.

---

## The 6 Business Phases

| Phase | Name | Focus |
|---|---|---|
| 0 | **Discovery** | Fill intake form, run market research, define ICP, establish positioning |
| 1 | **Foundation** | Lock strategy, set up operations, create brand voice, define product |
| 2 | **Build** | Build the product/deliverable, create marketing assets, prepare sales infrastructure |
| 3 | **Launch** | Go to market, begin outreach, activate marketing campaigns, onboard first customers |
| 4 | **Growth** | Optimize what works, expand channels, improve conversion, scale operations |
| 5 | **Optimize** | Reduce churn, increase LTV, systematize operations, explore adjacencies |

Each phase has a quality gate that must pass before advancing. The CEO enforces these gates and flags the human for review at key transitions.

---

## Prerequisites

**Required:**
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed and authenticated
- Git

**Optional but recommended:**
- [Everything Claude Code (ECC)](https://github.com/anthropics/everything-claude-code) for advanced skills, hooks, and rules

---

## Quick Start

```bash
# 1. Clone the template
git clone https://github.com/YOUR_USERNAME/agentic-enterprise-template.git my-business
cd my-business

# 2. Run setup
chmod +x setup.sh
./setup.sh

# 3. Fill out the intake form
# Open INTAKE.md and answer all 14 sections about your business.
# Or paste INTAKE_ASSISTANT.md into a Claude chat project for a guided experience.

# 4. Launch the CEO
claude
# Tell it: "You are the CEO. Read CLAUDE.md and start Phase 0."
```

That is it. The CEO will read your intake, activate Strategy & Research, and begin the Discovery phase.

---

## Template Structure

```
project-root/
├── CLAUDE.md                     # Master brain — every agent reads this
├── INTAKE.md                     # Business description (you fill this out)
├── INTAKE_ASSISTANT.md           # Guided intake for Claude chat projects
├── RESEARCH.md                   # Market/competitive research output
├── DECISIONS.md                  # Strategic decision log
├── PHASES.md                     # Roadmap with milestone gates
├── STATE.md                      # Session handoff state
├── STANDARDS.md                  # Operational standards
├── BLOCKED.md                    # Escalation log for stuck items
├── DEPARTMENTS.md                # Full department definitions
├── CONTINUOUS_IMPROVEMENT.md     # Improvement capture system
│
├── .claude/
│   ├── settings.json             # Project permissions
│   ├── agents/                   # Agent definitions (one per department)
│   ├── hooks/                    # Pre-commit, session-end hooks
│   ├── rules/                    # Quality enforcement, continuous learning
│   └── skills/                   # Slash command definitions
│
├── departments/                  # Department working directories
│   ├── strategy-research/
│   ├── product/
│   ├── marketing/
│   ├── sales-outreach/
│   ├── finance-operations/
│   ├── customer-success/
│   └── continuous-improvement/
│
├── docs/                         # Shared documentation (ICP, positioning, brand voice)
├── content/                      # Marketing content output
├── outreach/                     # Sales outreach drafts and templates
├── operations/                   # SOPs and operational documents
├── product/                      # Product specs and deliverables
├── support/                      # Help docs and onboarding materials
│
├── setup.sh                      # Setup script
├── .env.example                  # Environment variable template
├── .gitignore                    # Git ignore rules
├── TEMPLATE_README.md            # This file
├── TEMPLATE_CHANGELOG.md         # Template version history
└── TEMPLATE_BACKLOG.md           # Future improvement ideas
```

---

## Slash Commands

Once running, these skills are available:

| Command | What It Does |
|---|---|
| `/status` | Check all department statuses, current phase, and blockers |
| `/research-market` | Run market analysis for a specific topic or competitor |
| `/qualify-leads` | Score a list of prospects against your ICP |
| `/draft-outreach` | Generate personalized outreach sequences |
| `/review-metrics` | Analyze business metrics and surface insights |
| `/retro` | Run a structured business retrospective |

---

## Human Review Points

The CEO agent will pause and ask for your input at these moments:

**Mandatory (always pauses):**
- Discovery phase completes (before locking strategy)
- Architecture/strategy decisions are finalized
- Before any outreach is actually sent
- Before any money is spent or committed
- Before public launch

**Discretionary (pauses when needed):**
- A task has been blocked for more than one full session
- Two departments have conflicting requirements
- A quality gate is failing repeatedly
- Scope is creeping beyond what was defined in INTAKE.md

You stay in control. The AI executes. You decide.

---

## Philosophy

Traditional business advice tells founders to "wear many hats." This template takes a different approach: **give each hat to an AI agent and coordinate them like a CEO.**

The key insight is that most business operations follow repeatable patterns. Market research has a structure. Outreach sequences have a cadence. Financial models have formulas. Help documentation has a format. AI agents can execute these patterns consistently and tirelessly.

What AI cannot do — and what this template explicitly reserves for the human — is make judgment calls. Which market to pursue. Which customers to prioritize. What price to charge. When to pivot. Whether this outreach feels authentic. These decisions remain yours.

The file-based communication protocol (INBOX/OUTBOX/LOG) is not just organizational overhead. It creates an auditable record of every action, every decision, and every piece of work produced. When you return after a break, STATE.md tells you exactly where things stand. When you want to understand why a decision was made, DECISIONS.md has the context.

---

## Customization

### Adding a Department

1. Create the directory structure in both `departments/` and `.claude/agents/`
2. Write a `ROLE.md` defining the department's scope, ownership boundaries, and constraints
3. Create empty `INBOX.md`, `OUTBOX.md`, and `LOG.md` files
4. Create a native agent `.md` file with YAML frontmatter (model, tools, etc.)
5. Add the department to the table in `CLAUDE.md` and `DEPARTMENTS.md`
6. Update `PHASES.md` to include the department in relevant phases

### Removing a Department

1. Remove entries from `CLAUDE.md`, `DEPARTMENTS.md`, and `PHASES.md`
2. Delete the department directories from `departments/` and `.claude/agents/`
3. Redistribute any owned responsibilities to remaining departments

### Modifying Phases

Edit `PHASES.md` to change the phase definitions, quality gates, and department activation schedules. The system is flexible — you can have 3 phases or 10. Just make sure each phase has clear entry criteria, exit criteria, and a quality gate.

### Changing the Communication Protocol

The INBOX/OUTBOX/LOG structure is the backbone. If you modify it, update the protocol section in `CLAUDE.md` and all ROLE.md files to match.

---

## FAQ

**Q: Do I need to run all 7 departments?**
A: No. Start with the departments relevant to your current phase. In Phase 0, only Strategy & Research and Finance & Operations are active. Others activate as you progress.

**Q: Can I use this without ECC (Everything Claude Code)?**
A: Yes. ECC adds hooks, skills, and quality enforcement automation, but the core template works with just Claude Code CLI. You will need to invoke slash commands manually if you do not have ECC skills installed.

**Q: How long does a typical session take?**
A: 15-30 minutes of Claude Code usage per session. The template encourages short, focused sessions with clean handoffs via STATE.md rather than marathon sessions that degrade context quality.

**Q: Can multiple people use this simultaneously?**
A: The current version is designed for a single operator (the founder). Multi-user support is on the backlog. In the meantime, coordinate through STATE.md and avoid running two sessions targeting the same department simultaneously.

**Q: What if the AI makes a bad decision?**
A: The AI should not be making decisions — only producing deliverables and recommendations. All decisions go through you. If an agent produces bad work, flag it in BLOCKED.md, provide feedback, and the CEO will route a correction task.

**Q: How do I pick up where I left off after a break?**
A: Start a new Claude Code session and tell the agent to read STATE.md. It will know exactly what was accomplished, what is in progress, and what to work on next.

**Q: Can I use this for a software business specifically?**
A: Absolutely. The Product department can build software, and you can augment it with the coding-focused agents from the original Titan Fitness template (Frontend, Backend, Database, DevOps, QA, Design). See the Customization section for how to add departments.

**Q: What happens to my data?**
A: Everything stays in your local repository. The template is just Markdown files and directory structure. No external services are required unless you choose to integrate them via API keys in `.env`.

---

## License

MIT License. Use this template for any purpose, commercial or otherwise. Attribution appreciated but not required.

---

## Credits

Built by Logan using Claude Code and the [Everything Claude Code](https://github.com/anthropics/everything-claude-code) ecosystem.

Inspired by the belief that solo founders should be able to operate with the organizational rigor of a well-run company, not because they have a large team, but because they have well-structured AI agents doing the work.

---

*Template Version: 1.0.0 | Last Updated: 2026-03-29*
