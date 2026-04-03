# Contributing to uft-forge

Anyone at UFT can propose a new skill. IT reviews and merges.

## Before You Build

Ask yourself:
- Is this a task I or my team repeat at least weekly?
- Would a written procedure (not just a prompt) help Claude do it consistently?
- Is the output format predictable enough to specify?

If yes to all three — build the skill.

## Skill File Structure

Every skill lives in its own folder under the right pack:

```
skills/
  [pack]/
    [skill-name]/
      SKILL.md        # required — the skill definition
      script.sh       # optional — a script Claude can run
      resources/      # optional — reference files Claude should read
```

## Writing a SKILL.md

```markdown
---
name: your-skill-name
description: >
  One or two sentences describing exactly when this skill should trigger.
  Be specific — Claude uses this to decide when to activate the skill.
  Include trigger phrases: "triggered by phrases like X, Y, Z".
allowed-tools: Read, Write, WebSearch
---

# Skill Title

## When to Use
Describe the scenario this skill handles.

## Instructions
Step-by-step instructions Claude will follow.
Be explicit about:
- What inputs to expect (files, folder, pasted text)
- What steps to take
- What format the output should be in
- Any constraints (e.g., "do not delete files", "ask before overwriting")

## Output Format
Describe exactly what the output should look like.

## Example
Input: [describe a realistic input]
Output: [describe what Claude should produce]
```

## Submitting a Skill

1. Fork the repo (or create a branch if you have Write access)
2. Add your skill folder under the right pack
3. Open a pull request with:
   - Title: `Add skill: [skill-name]`
   - Description: What it does, who it's for, how to trigger it
4. IT will review within 2 business days

## Skill Naming Conventions

- Folder names: `kebab-case` (e.g., `weekly-variance`, `email-triage`)
- Skill `name` in frontmatter: `kebab-case`, matches folder name
- Keep names short and action-oriented: `expense-review` not `review-expense-reports-for-budget-overruns`

## Which Pack Does My Skill Belong In?

| Pack | For |
|------|-----|
| `finance/` | Financial controllers, CFO, accounting |
| `operations/` | Ops, project management, admin |
| `it/` | IT, security, developers |
| `shared/` | Everyone — email, research, weekly prep |

If unsure, use `shared/`.
