# uft-forge

> The UFT Skills Hub — reusable Claude AI skills, context, and role packs for the whole team.

**uft-forge** is the central repository for Claude skills used across UFT. IT maintains it. Everyone benefits from it. When a new skill is built, it lands here and deploys to the whole team in seconds.

---

## What's Inside

| Folder | What it contains |
|--------|-----------------|
| `skills/finance/` | Skills for financial controllers and CFO |
| `skills/operations/` | Skills for operations and project management |
| `skills/it/` | Skills for IT and security teams |
| `skills/shared/` | Skills everyone uses |
| `context/` | Shared knowledge files — org context, policies, templates |
| `packs/` | Role install scripts — one command, all skills for your role |

---

## Install

### Option 1 — Full install (all skills)

**macOS / Linux:**
```bash
curl -s https://raw.githubusercontent.com/narenvivek/uft-forge/main/install.sh | bash
```

**Windows (PowerShell as Administrator):**
```powershell
irm https://raw.githubusercontent.com/narenvivek/uft-forge/main/install.ps1 | iex
```

### Option 2 — Role pack (install only what you need)

```bash
# Finance team
curl -s https://raw.githubusercontent.com/narenvivek/uft-forge/main/packs/finance-pack.sh | bash

# Operations team
curl -s https://raw.githubusercontent.com/narenvivek/uft-forge/main/packs/ops-pack.sh | bash

# IT / Dev team
curl -s https://raw.githubusercontent.com/narenvivek/uft-forge/main/packs/it-pack.sh | bash
```

### Option 3 — Manual (clone and symlink)

```bash
git clone https://github.com/narenvivek/uft-forge.git ~/.claude/forge
ln -sf ~/.claude/forge/skills/* ~/.claude/skills/
```

---

## Update

When skills are updated, pull the latest:

```bash
cd ~/.claude/forge && git pull
```

Symlinked installs update instantly. Script-based installs re-run the pack script.

---

## Using a Skill

Skills trigger automatically when Claude recognizes your intent. You can also trigger them explicitly:

```
/weekly-variance
/expense-review
/email-triage
```

Or just describe what you want and Claude will pick the right skill:

> "Review this expense report and flag anything over budget"

---

## Context Files

The `context/` folder contains shared knowledge Claude can reference in any session. Point Claude at this folder in your CoWork Project setup:

> "Use the files in the context folder as background for all tasks in this project."

---

## Contributing a New Skill

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to propose, build, and submit a new skill.

---

## Repo Governance

| Role | GitHub permission | Responsibility |
|------|------------------|---------------|
| IT Admin | Maintainer | Review and merge PRs, manage releases |
| Power users | Write | Propose skills via pull request |
| All staff | Read | Install and use |

---

*Maintained by UFT IT · Powered by Claude for Teams*
