---
name: email-triage
description: >
  Sorts, prioritizes, and extracts action items from a set of emails.
  Triggered by phrases like "triage my email", "sort these emails",
  "email triage", "what needs a response", "prioritize inbox".
allowed-tools: Read, Write
---

# Email Triage

## When to Use
When you have a batch of emails (pasted or in files) and need to quickly
understand what requires action, what is informational, and what can wait.

## Instructions

1. Read all email content provided
2. For each email, determine:
   - Priority: URGENT (needs response today) / ACTION (needs response this week)
     / FYI (informational, no response needed) / JUNK (no action)
   - Required action (if any): respond, approve, forward, schedule, review
   - Deadline (if mentioned)
3. Group emails by priority
4. For URGENT emails, draft a one-paragraph suggested reply
5. Extract all action items as a checklist

## Output Format

### Email Triage — [Date]

#### URGENT — Respond Today
| From | Subject | Action Required | Deadline |
|------|---------|----------------|----------|

#### ACTION — Respond This Week
| From | Subject | Action Required | By When |
|------|---------|----------------|---------|

#### FYI — No Response Needed
| From | Subject | Why FYI |
|------|---------|---------|

#### Suggested Replies

**Re: [Subject of most urgent email]**
[Draft reply — 2-4 sentences, professional tone]

#### Action Checklist
- [ ] [Action item — owner if determinable]

## Constraints
- Do not send any emails
- If an email contains a meeting invite, note the time and ask if it should be accepted
- Keep suggested replies concise and professional
