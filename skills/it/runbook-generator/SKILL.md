---
name: runbook-generator
description: >
  Generates a structured operational runbook from scripts, configuration files,
  or incident notes. Triggered by phrases like "generate runbook", "write a
  runbook", "create runbook for", "document this process".
allowed-tools: Read, Write
---

# Runbook Generator

## When to Use
When you need to document an operational process, incident response procedure,
or deployment step so another engineer can execute it reliably.

## Instructions

1. Read all relevant files in the working folder (scripts, configs, incident notes)
2. Understand the process: what it does, when to run it, what can go wrong
3. Structure a complete runbook with all required sections
4. For each step: include the exact command, expected output, and what to do if it fails
5. Include a rollback section

## Output Format

### Runbook: [Process Name]
**Version:** 1.0 | **Owner:** [if determinable] | **Last Updated:** [today's date]

#### Purpose
One paragraph: what this runbook covers and when to use it.

#### Prerequisites
- Access/permissions required
- Tools that must be installed
- Environment variables or configs that must be set

#### Steps

**Step 1 — [Step Name]**
```bash
[exact command]
```
Expected output:
```
[what success looks like]
```
If this fails: [exact troubleshooting instruction]

[repeat for each step]

#### Validation
How to confirm the process completed successfully end-to-end.

#### Rollback
Steps to undo or recover if the process fails partway through.

#### Escalation
If this runbook cannot resolve the issue: who to contact and how.

## Constraints
- Do not execute any commands — document them only
- Flag any step that is irreversible with a ⚠️ WARNING header
- If a script has unclear intent, describe what it appears to do and flag for human review
