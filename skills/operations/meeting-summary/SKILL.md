---
name: meeting-summary
description: >
  Converts meeting notes, transcripts, or raw notes into a structured summary
  with decisions, action items, and open questions. Triggered by phrases like
  "meeting summary", "summarize these notes", "extract action items",
  "what did we decide".
allowed-tools: Read, Write
---

# Meeting Summary

## When to Use
After a meeting when you have notes or a transcript and need a clean,
actionable summary to share with attendees or stakeholders.

## Instructions

1. Read the meeting notes or transcript file(s)
2. Extract: meeting purpose, attendees, key discussion points,
   decisions made, action items with owners and due dates, open questions
3. Write a one-paragraph executive summary (3-5 sentences max)
4. Format action items clearly with owner and due date
5. Separate decisions (made) from open questions (still pending)

## Output Format

### Meeting Summary — [Meeting Name] — [Date]
**Attendees:** [list]
**Duration:** [if known]

#### Summary
[3-5 sentence paragraph capturing the purpose and key outcomes]

#### Decisions Made
- [Decision 1] — decided by [person/group]
- [Decision 2]

#### Action Items

| # | Action | Owner | Due Date | Priority |
|---|--------|-------|----------|----------|

#### Open Questions
- [Question — who will answer it]

#### Next Meeting
[Date/time if mentioned, or "TBD"]

## Constraints
- Do not invent action items or decisions not present in the notes
- If owner is unclear for an action item, mark as "[Assign owner]"
- Flag any decision that appears to contradict a prior decision if context is available
