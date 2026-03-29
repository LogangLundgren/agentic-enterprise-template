# Continuous Learning Integration — Agentic Enterprise

This rule connects ECC's automatic pattern extraction with the business improvement pipeline.

## Session Summary Auto-Save

At the end of every session (when the Stop hook fires), the department should:

1. Update STATE.md with session accomplishments (existing rule)
2. ECC's session hooks will automatically save session data

## Pattern-to-OUTBOX Bridge

When ECC's learning system extracts a pattern or instinct:

1. If the pattern is business-specific (applies only to this venture), save as ECC instinct
2. If the pattern is template-level (would improve any business using this template):
   - Save as ECC instinct AND
   - Write a `TEMPLATE_IMPROVEMENT` entry to the active department's OUTBOX.md

## Business-Specific Instinct Categories

- `OUTREACH_PATTERN` — What outreach approaches get responses
- `CONTENT_PATTERN` — What content performs well
- `PRICING_PATTERN` — What pricing strategies work for this market
- `PROCESS_PATTERN` — What operational processes are efficient
- `CUSTOMER_PATTERN` — What keeps customers happy or causes churn
- `RESEARCH_PATTERN` — What research methods yield actionable insights
- `CONVERSION_PATTERN` — What drives prospects to buy

## Instinct Confidence Thresholds

- **Low confidence (< 0.5):** Save as pending instinct only. Do not write to OUTBOX.
- **Medium confidence (0.5-0.8):** Save as instinct. Write to OUTBOX if template-level.
- **High confidence (> 0.8):** Save as instinct. Write to OUTBOX. Consider promoting to a skill if the pattern is procedural.

## Cross-Session Learning

The Continuous Improvement Manager should review accumulated instincts during retrospectives:

1. Which outreach messages got the highest response rates?
2. Which content drove the most traffic or conversions?
3. Which processes had the most friction flags?
4. Which customer interactions led to churn vs expansion?

These patterns feed back into department playbooks and STANDARDS.md updates.
