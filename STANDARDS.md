# STANDARDS.md — Business Operation Standards

> **The CEO/Orchestrator owns this file. All departments must follow these standards.**
> **Violations are flagged during quality gate reviews.**

---

## Brand Voice Consistency

All customer-facing content must align with the brand identity defined in INTAKE.md.

### Tone Guidelines

- Match the brand adjectives listed in INTAKE.md for every piece of customer-facing content
- Maintain consistent voice across all channels: website, email, social media, outreach, support
- When in doubt, re-read the INTAKE.md brand section before writing
- Adapt formality level to the channel (LinkedIn = more professional, Twitter/X = more casual) while keeping core voice intact

### Forbidden Words & Phrases

- Never use "synergy," "leverage" (as a verb), "circle back," "move the needle," or "disrupt" unless the brand explicitly embraces startup jargon
- Avoid superlatives without evidence ("best in class," "world-class," "#1") unless backed by data
- No filler phrases: "in order to" (use "to"), "at the end of the day," "it goes without saying"
- No competitor bashing — differentiate on strengths, not attacks

### Brand Review Requirement

Every piece of customer-facing content must be reviewed against brand adjectives before publishing. The Marketing department owns brand voice enforcement; other departments request review via their OUTBOX.

---

## Outreach Standards

### Personalization Requirements

- Every outreach message must include at least ONE specific detail about the recipient (company, role, recent activity, mutual connection, or relevant pain point)
- No mass-blast generic messages — each message must feel individually written
- Reference something the recipient has done, said, or published when possible
- Use the recipient's first name (verify spelling)

### Follow-Up Cadence

- **First follow-up:** 3-5 business days after initial outreach
- **Second follow-up:** 5-7 business days after first follow-up
- **Third follow-up:** 7-10 business days after second follow-up (breakup email)
- **Maximum touches:** 4 total (initial + 3 follow-ups) unless the prospect engages
- Each follow-up must add NEW value (insight, resource, angle) — never just "bumping this up"

### Compliance

- **Never spam.** All outreach must be targeted, relevant, and respectful
- **Respect opt-outs immediately.** If someone says "not interested" or "unsubscribe," remove them from all sequences within 24 hours
- **CAN-SPAM compliance:** Include physical address, clear sender identity, and unsubscribe mechanism in all commercial email
- **GDPR compliance:** If targeting EU prospects, ensure lawful basis for contact and honor data deletion requests
- Log every outreach action in the Sales & Outreach department's LOG.md

---

## Data Tracking Requirements

### Outreach Tracking

- Every outreach message (email, LinkedIn, DM, call) must be logged with: date, recipient, channel, message summary, and outcome
- Track open rates, response rates, and conversion rates per channel
- Log all follow-up actions and their outcomes

### Customer Interaction Tracking

- Every customer interaction must be recorded: support tickets, calls, emails, feedback sessions
- Track customer health scores and update them after every meaningful interaction
- Log churn reasons for every lost customer

### Metrics Cadence

- **Daily:** Outreach sent, responses received
- **Weekly:** Pipeline updates, conversion rates, revenue tracking
- **Monthly:** Full metric review, trend analysis, department performance
- Revenue must be tracked to the dollar — no rounding, no estimates for actual revenue

### Metric Ownership

| Metric Category | Owning Department |
|---|---|
| Revenue & Financial | Finance & Operations |
| Marketing & Content | Marketing |
| Sales & Pipeline | Sales & Outreach |
| Customer Health | Customer Success |
| Product Usage | Product |

---

## Content Standards

### SEO Requirements

- Every published page/post must have: target keyword, meta title (< 60 chars), meta description (< 160 chars)
- Use header hierarchy properly (H1 > H2 > H3, one H1 per page)
- Include internal links to related content where relevant
- Alt text on all images
- Target keyword density: 1-2% (natural inclusion, never stuffing)

### Readability

- Target Flesch-Kincaid grade level 8 or below for general content
- Short paragraphs (3-4 sentences max)
- Use bullet points and subheadings to break up dense information
- Lead with the most important information (inverted pyramid)

### CTA Requirements

- Every piece of content must have a clear call-to-action
- CTAs must be specific ("Start your free trial" not "Click here")
- One primary CTA per page/email — secondary CTAs are acceptable but must not compete

### Image & Formatting

- All images must be optimized for web (< 200KB for standard images)
- Consistent image style that matches brand guidelines
- Use whitespace generously — dense pages drive readers away
- Mobile-responsive formatting is mandatory

---

## Document Standards

### File Naming Conventions

- Use kebab-case for all file names: `market-research-q1.md`, `competitor-analysis.md`
- Prefix with date for time-sensitive documents: `2024-01-15-weekly-metrics.md`
- No spaces in file names — ever

### Markdown Formatting

- Use ATX-style headers (`#`, `##`, `###`)
- One blank line before and after headers
- Use fenced code blocks with language identifiers
- Tables must be aligned and readable in raw markdown

### Date Formats

- **In documents:** YYYY-MM-DD (e.g., 2024-01-15)
- **In prose:** Month DD, YYYY (e.g., January 15, 2024)
- **In file names:** YYYY-MM-DD prefix

### Version Tracking

- Major documents include a version number and last-updated date
- Changes to strategy documents are logged in DECISIONS.md
- Previous versions are preserved in git history — never delete, always update

---

## Communication Standards

### INBOX/OUTBOX Format Compliance

- All inter-department communication must follow the format defined in CLAUDE.md
- Messages must include: timestamp, priority, description, and acceptance criteria
- No unstructured messages between departments — everything goes through the system

### LOG.md Requirements

- Every meaningful action gets a LOG.md entry
- Entries must include: timestamp, action taken, outcome, and any decisions made
- LOG.md is append-only — never edit or delete previous entries
- If an action fails, log the failure AND the recovery action

### Response Expectations

- HIGH priority items: address in the current session
- MEDIUM priority items: address within 2 sessions
- LOW priority items: address within the current phase

---

## Financial Standards

### Cost Tracking

- All business costs must be tracked in a central ledger maintained by Finance & Operations
- Every tool, subscription, or service cost is recorded with: amount, frequency, purpose, and approver
- No recurring costs are committed without CEO approval

### Pricing Discipline

- All pricing changes must be logged in DECISIONS.md with rationale
- Pricing must be informed by competitive analysis (see RESEARCH.md)
- No ad-hoc discounts without a documented discount policy
- Track revenue impact of every pricing change

### Budget Approval

- Expenditures under $50/month: department can approve independently (log in OUTBOX)
- Expenditures $50-$500/month: CEO approval required
- Expenditures over $500/month: CEO approval + documented ROI analysis

---

## Quality Standards

### Customer-Facing Content

- No customer-facing content ships without review by at least one other department
- Marketing reviews all content for brand voice compliance
- Typos, broken links, and formatting errors are unacceptable — proofread everything

### Outreach Quality

- No outreach without ICP qualification — every prospect must match the Ideal Customer Profile defined in RESEARCH.md
- Outreach messages are reviewed by Sales & Outreach lead before new templates go live
- A/B test subject lines and messaging before scaling any sequence

### Pricing & Positioning

- No pricing is published without competitive analysis backing it
- Positioning claims must be substantiated — no vaporware marketing
- Customer testimonials and case studies require explicit permission

### Deliverable Quality

- All deliverables must meet the acceptance criteria defined in the originating task
- "Done" means tested, reviewed, and verified — not just "code complete" or "draft written"
- Quality gate failures block phase advancement — no exceptions
