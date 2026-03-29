---
name: research-market
description: Run market analysis for the current business — competitive landscape, ICP validation, and positioning
user_invocable: true
---

# /research-market — Market Research Skill

## Trigger

User runs `/research-market` or asks for market analysis.

## Steps

1. Read INTAKE.md for business context and ICP
2. Read RESEARCH.md for any existing research
3. Use WebSearch to find:
   - Competitors mentioned in INTAKE.md + discover new ones
   - Market size and growth data
   - Industry trends and news
   - Customer forums, Reddit threads, review sites where ICP hangs out
4. For each competitor found:
   - Visit their website (WebFetch)
   - Document pricing, positioning, features
   - Identify strengths and weaknesses
5. Synthesize findings into RESEARCH.md sections
6. Update competitive matrix
7. Recommend positioning adjustments based on findings
8. Log the research session to Strategy & Research LOG.md

## Output

Updated RESEARCH.md with:
- Market overview with size estimates and sources
- Minimum 3 competitor profiles
- Competitive matrix
- ICP validation or refinement
- Positioning recommendations
