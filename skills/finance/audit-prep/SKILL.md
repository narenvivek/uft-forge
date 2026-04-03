---
name: audit-prep
description: >
  Prepares audit-ready documentation and checklists from financial files,
  reconciliation data, or period-end records. Triggered by phrases like
  "audit prep", "prepare for audit", "audit checklist", "period-end close".
allowed-tools: Read, Write
---

# Audit Preparation Assistant

## When to Use
At period-end or before an audit when you need to organize documentation,
identify gaps, and produce a readiness checklist.

## Instructions

1. Read all files in the working folder
2. Identify the audit period from file names or content
3. For each financial area found, assess documentation completeness:
   - Bank reconciliations
   - Accounts payable/receivable aging
   - Journal entries with supporting docs
   - Expense reports and approvals
   - Revenue recognition records
4. Produce a readiness checklist with status per area
5. List all identified gaps with recommended remediation steps
6. Generate a document index of all files reviewed

## Output Format

### Audit Preparation Report — [Period]

#### Readiness Summary
- Areas reviewed: N
- Areas complete: N
- Areas with gaps: N
- Estimated prep time remaining: [low / medium / high]

#### Checklist by Area

| Area | Status | Documents Found | Gaps |
|------|--------|----------------|------|
| Bank Reconciliation | ✅ Complete / ⚠️ Partial / ❌ Missing | [list] | [list] |

#### Gap Remediation Plan
For each gap: what's missing, who likely owns it, suggested action

#### Document Index
List of all files reviewed with a one-line description of contents

## Constraints
- Do not modify any source files
- Flag any document that appears incomplete or unsigned
- Note any figures that appear inconsistent across documents
