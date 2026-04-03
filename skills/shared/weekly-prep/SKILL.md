---
name: weekly-prep
description: >
  Prepares a structured weekly briefing from calendars, emails, notes, or
  task lists. Triggered by phrases like "weekly prep", "prepare my week",
  "what's coming up", "weekly briefing", "Monday prep".
allowed-tools: Read, Write
---

# Weekly Prep

## When to Use
At the start of the week (or end of prior week) to orient around priorities,
upcoming commitments, and open items.

## Instructions

1. Read any input files provided (calendar exports, task lists, notes, last week's status)
2. Extract all meetings and commitments for the week
3. Identify open action items carried over from prior week
4. Determine the top 3 priorities for the week
5. Flag any conflicts, tight deadlines, or items needing advance preparation
6. Produce a clean one-page weekly briefing

## Output Format

### Weekly Briefing — Week of [Monday Date]

#### Top 3 Priorities This Week
1. [Priority] — due [date]
2. [Priority] — due [date]
3. [Priority] — due [date]

#### Calendar — Key Commitments
| Day | Time | Meeting/Event | Prep Needed? |
|-----|------|--------------|-------------|

#### Open Action Items Carried Forward
| Item | From | Due | Status |
|------|------|-----|--------|

#### Flags & Watch Items
- [Deadline conflict, preparation needed, decision required]

#### Quick Wins (can be done in <30 min)
- [Small task worth clearing this week]

## Constraints
- Do not access or read email or calendar systems directly — only process files provided
- If no input files are provided, ask the user to paste their calendar or task list
- Keep the briefing to one page — prioritize ruthlessly
