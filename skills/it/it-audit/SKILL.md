---
name: it-audit
description: >
  Scans a directory or set of files for security issues, policy violations,
  and anomalies. Returns a structured IT audit report. Triggered by phrases
  like "it audit", "security scan", "audit this folder", "check for issues",
  "find security problems".
allowed-tools: Read, Bash
---

# IT Audit Skill

## When to Use
When you need to review a codebase, configuration folder, or file set for
security issues, hardcoded credentials, policy violations, or anomalies.

## Instructions

1. Read all files in the working folder recursively
2. Scan for the following issue categories:
   - **Credentials:** hardcoded passwords, API keys, tokens, secrets
     (look for patterns: `password=`, `api_key=`, `secret=`, `token=`, `Bearer `)
   - **Dangerous operations:** destructive shell commands, unparameterized
     database deletes, dynamic code execution functions, shell injection risks
   - **Exposed sensitive files:** `.env`, `.pem`, `.key`, private key files,
     `credentials.json` present in the working directory
   - **Weak cryptography:** use of MD5 or SHA1 for password hashing,
     deprecated authentication patterns
   - **Permissions issues:** world-writable files if on Linux (use `ls -la`)
3. List files modified in the last 24 hours separately
4. Produce a severity-ranked report

## Output Format

### IT Audit Report — [Directory] — [Date]

#### Summary
- Files scanned: N
- Critical findings: N
- High findings: N
- Medium findings: N
- Files modified in last 24h: N

#### Findings

| Severity | File | Line | Issue | Recommended Action |
|----------|------|------|-------|--------------------|
| CRITICAL | | | | |
| HIGH | | | | |
| MEDIUM | | | | |

#### Recently Modified Files
| File | Modified | Size |
|------|----------|------|

#### Clean Areas
[List file categories or directories with no findings]

## Constraints
- Do not modify any files
- Do not execute any found scripts or binaries
- Report findings only — do not auto-remediate
