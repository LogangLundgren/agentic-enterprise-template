---
name: draft-outreach
description: Generate personalized outreach messages for qualified leads based on ICP and research
user_invocable: true
---

# /draft-outreach — Outreach Drafting Skill

## Trigger

User runs `/draft-outreach` for specific leads or all qualified leads.

## Steps

1. Read INTAKE.md (offer, ICP, sales details, brand voice)
2. Read RESEARCH.md (positioning, key messages)
3. Read `outreach/qualified-leads.md` for prospect details
4. Read STANDARDS.md (outreach standards section)
5. For each qualified lead:
   - Research the specific person/company for personalization hooks
   - Draft initial outreach message (email/LinkedIn/DM based on INTAKE preference)
   - Draft 2-3 follow-up messages with different angles
   - Include relevant proof point if available
6. Apply brand voice and tone from INTAKE.md
7. Ensure CAN-SPAM / GDPR compliance (opt-out, honest subject lines)
8. Output drafts to `outreach/drafts/{date}-{prospect-name}.md`
9. Mark all drafts as **PENDING HUMAN APPROVAL**
10. Log to Sales & Outreach LOG.md

## CRITICAL CONSTRAINT

These are DRAFTS. The human founder reviews and sends them. Never imply these will be auto-sent.

## Output

Per prospect:
- Initial outreach message
- 2-3 follow-up messages
- Personalization notes
- Recommended send timing
- Status: PENDING HUMAN APPROVAL
