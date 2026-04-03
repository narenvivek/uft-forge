---
name: log-analyzer
description: >
  Analyzes system, application, or security log files and extracts errors,
  anomalies, and patterns. Triggered by phrases like "analyze logs",
  "check the logs", "what errors are in", "log analysis", "find anomalies".
allowed-tools: Read, Write, Bash
---

# Log Analyzer

## When to Use
When you have log files (system logs, application logs, security logs,
access logs) and need to identify errors, patterns, or anomalies quickly.

## Instructions

1. Read the log files in the working folder
2. Detect the log format (syslog, JSON, Apache, nginx, Windows Event, custom)
3. Extract and categorize:
   - ERROR and CRITICAL level entries
   - WARNING entries (summarize — do not list every one)
   - Authentication failures and repeated failed logins
   - Unusual access patterns (same IP, off-hours access, unusual endpoints)
   - Service restarts, crashes, or timeouts
4. Build a timeline of significant events
5. Identify the top 3 issues by frequency or severity

## Output Format

### Log Analysis — [File(s)] — [Time Range]

#### At a Glance
- Log period: [start] to [end]
- Total entries analyzed: N
- Errors: N | Warnings: N | Auth failures: N

#### Top Issues

**1. [Issue Name] — Severity: HIGH/MEDIUM/LOW**
- Occurrences: N (first: [time], last: [time])
- Pattern: [describe what's happening]
- Recommended action: [specific next step]

#### Error Timeline
| Time | Level | Source | Message (truncated) |
|------|-------|--------|---------------------|

#### Authentication Anomalies
| Time | User/IP | Event | Count |
|------|---------|-------|-------|

#### Recommended Immediate Actions
1. [Action]
2. [Action]

## Constraints
- Do not modify log files
- Truncate individual log lines to 120 characters in the report
- If logs contain PII (emails, names, SSNs), note their presence but redact in output
