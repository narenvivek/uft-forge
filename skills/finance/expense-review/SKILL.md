---
name: expense-review
description: >
  Reviews expense reports or expense data files and flags items that exceed
  thresholds, appear unusual, or require approval. Triggered by phrases like
  "review expenses", "expense report", "flag expenses over", "check spending".
allowed-tools: Read, Write
---

# Expense Review

## When to Use
When reviewing submitted expenses, monthly spend files, or corporate card
statements for anomalies, policy violations, or approval flags.

## Instructions

1. Read the expense file(s) in the working folder
2. Apply the following review criteria:
   - Flag any single item over $2,000
   - Flag any category where monthly total exceeds $10,000
   - Flag any item with a missing description or receipt note
   - Flag any item categorized as "Miscellaneous" over $500
   - Flag duplicate amounts on the same date
3. Produce a summary and flagged items list
4. For clean items, confirm with a total count

## Output Format

### Expense Review — [File Name / Period]

#### Overview
- Total expenses reviewed: N items
- Total amount: $X
- Items flagged: N
- Items clear: N

#### Flagged Items

| # | Date | Description | Category | Amount | Flag Reason |
|---|------|-------------|----------|--------|-------------|

#### Action Required
List each flagged item with a one-line recommended action
(e.g., "Request receipt", "Confirm business purpose", "Escalate for approval")

#### Cleared Items Summary
- [Category]: N items, $X total — all within policy

## Constraints
- Do not modify the source expense file
- If currency is ambiguous, assume USD and note the assumption
- Do not make approval decisions — only flag for human review
