---
name: review-metrics
description: Pull and analyze current business metrics across all departments
user_invocable: true
---

# /review-metrics — Business Metrics Review Skill

## Trigger

User runs `/review-metrics` or asks for a metrics update.

## Steps

1. Read STATE.md for current key metrics
2. Read all department OUTBOXes for reported metrics
3. Read `docs/finance/` for financial data
4. Compile metrics across categories:
   - **Revenue**: MRR, total revenue, ARPU, revenue growth rate
   - **Sales**: Outreach sent, response rate, conversion rate, pipeline value
   - **Marketing**: Traffic, leads generated, content published, email open rates
   - **Customer**: Active customers, churn rate, NPS, support tickets
   - **Operations**: Costs, burn rate, runway, efficiency ratios
5. Compare against targets from INTAKE.md (Metrics & Goals section)
6. Identify:
   - Metrics on track (green)
   - Metrics at risk (yellow)
   - Metrics off track (red)
7. Generate recommendations for off-track metrics
8. Update STATE.md key metrics table
9. Output full report to `docs/metrics-review-{date}.md`
10. Log to Continuous Improvement LOG.md

## Output

Metrics dashboard with:
- Traffic light status for each metric
- Trend arrows (up/down/flat)
- Comparison to targets
- Top 3 recommendations for improvement
