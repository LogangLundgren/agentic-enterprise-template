---
name: qualify-leads
description: Score and qualify a list of prospects against the ICP from INTAKE.md and RESEARCH.md
user_invocable: true
---

# /qualify-leads — Lead Qualification Skill

## Trigger

User runs `/qualify-leads` with a list of prospects or a source to find them.

## Steps

1. Read INTAKE.md (ICP section) and RESEARCH.md (ICP refinement)
2. Build qualification criteria from ICP:
   - Industry match
   - Company size match
   - Role/title match
   - Pain point alignment
   - Budget fit
3. For each prospect:
   - Research via WebSearch (company, role, recent activity)
   - Score against criteria (1-5 scale per criterion)
   - Calculate overall qualification score (weighted average)
   - Flag as: HOT (80%+), WARM (60-79%), COLD (<60%)
4. Output qualified prospect list with scores and reasoning
5. Write results to `outreach/qualified-leads.md`
6. Log to Sales & Outreach LOG.md

## Output

Qualified prospect list with:
- Name, company, title
- Score per criterion
- Overall score and tier (HOT/WARM/COLD)
- Personalization hooks identified during research
- Recommended outreach channel
