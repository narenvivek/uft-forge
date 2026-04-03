---
name: weekly-variance
description: >
  Analyzes financial data to produce a weekly variance report comparing actuals
  to budget or prior period. Triggered by phrases like "weekly variance",
  "run variance report", "compare actuals to budget", "what's over budget".
allowed-tools: Read, Write
---

# Weekly Variance Report

## When to Use
When you have expense, revenue, or budget data and need to identify what's
on track, what's over, and what needs attention.

## Instructions

1. Read all files in the working folder relevant to variance analysis
   (look for files named with: budget, actual, expense, revenue, Q1/Q2/Q3/Q4)
2. Identify all line items and their budget vs. actual figures
3. Calculate variance (Actual - Budget) and variance % ((Actual - Budget) / Budget × 100)
4. Flag any item where variance % exceeds ±10%
5. Sort flagged items by absolute variance descending
6. Produce the output table below

## Output Format

### Weekly Variance Report — [Period]
**Generated:** [date]

#### Summary
- Total budget: $X
- Total actual: $X
- Net variance: $X ([+/-]X%)
- Items flagged (>10% variance): N

#### Variance Detail

| Category | Budget | Actual | Variance | Var % | Status |
|----------|--------|--------|----------|-------|--------|
| [item]   | $X     | $X     | $X       | X%    | ⚠️ OVER / ✅ OK |

#### Items Requiring Attention
For each flagged item, write one sentence explaining likely cause and recommended action.

## Constraints
- Do not delete or modify source files
- If budget column is missing, note it and use prior period as comparison
- Round all figures to 2 decimal places
