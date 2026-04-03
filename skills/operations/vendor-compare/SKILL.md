---
name: vendor-compare
description: >
  Compares vendor proposals, quotes, or contracts across multiple options and
  produces a structured recommendation. Triggered by phrases like "compare
  vendors", "vendor comparison", "which vendor should we choose", "compare
  these proposals".
allowed-tools: Read, Write
---

# Vendor Comparison

## When to Use
When evaluating 2 or more vendors, proposals, or quotes for a purchase,
contract, or service decision.

## Instructions

1. Read all vendor files in the working folder
2. Extract from each vendor: pricing, contract terms, key features/capabilities,
   implementation timeline, support terms, and any red flags or gaps
3. Build a side-by-side comparison table
4. Score each vendor on: Cost (30%), Capability fit (30%),
   Timeline (20%), Risk (20%)
5. Write a one-paragraph recommendation with rationale

## Output Format

### Vendor Comparison — [Category/Project]

#### Side-by-Side Overview

| Criteria | Vendor A | Vendor B | Vendor C |
|----------|----------|----------|----------|
| Total cost | | | |
| Contract term | | | |
| Key capabilities | | | |
| Implementation time | | | |
| Support terms | | | |
| Red flags | | | |

#### Scoring

| Vendor | Cost (30%) | Capability (30%) | Timeline (20%) | Risk (20%) | Total |
|--------|-----------|-----------------|---------------|-----------|-------|

#### Recommendation
[One paragraph: recommended vendor, primary reasons, key conditions or risks to manage]

## Constraints
- Only use information present in the source files
- Flag any vendor where critical information is missing
- Do not make the final decision — provide analysis for human review
