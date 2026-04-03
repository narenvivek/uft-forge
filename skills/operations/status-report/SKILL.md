---
name: status-report
description: >
  Generates a structured project or operational status report from notes,
  updates, emails, or data files. Triggered by phrases like "status report",
  "weekly update", "generate status", "write the project update".
allowed-tools: Read, Write
---

# Status Report Generator

## When to Use
When you need to turn raw notes, emails, meeting outputs, or data into a
clean, structured status report for leadership or stakeholders.

## Instructions

1. Read all input files in the working folder (notes, emails, data, prior reports)
2. Extract: accomplishments this period, work in progress, blockers/risks,
   upcoming milestones, and any items needing decisions
3. Format into the standard UFT status report structure
4. Keep language concise — one line per item where possible
5. Flag anything that looks like a blocker or at-risk milestone

## Output Format

### Status Report — [Project/Team] — [Period]

**Overall Status:** 🟢 On Track / 🟡 At Risk / 🔴 Off Track

#### Accomplished This Period
- [Item 1]
- [Item 2]

#### In Progress
| Item | Owner | Due | Status |
|------|-------|-----|--------|

#### Blockers & Risks
| Issue | Impact | Owner | Action Needed |
|-------|--------|-------|---------------|

#### Upcoming This Period
- [Milestone / deliverable with date]

#### Decisions Needed
- [Decision required, from whom, by when]

## Constraints
- Do not invent status or progress — only report what is in the source files
- If owner information is missing, note "[Owner TBD]"
- Keep the report to one page equivalent — be concise
