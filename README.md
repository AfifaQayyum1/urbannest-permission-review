## Task 3: Authentication Log Analysis

This task demonstrates SSH authentication log analysis using Bash, grep, and awk.

All usernames, IP addresses, and log entries are fictional sample data created for educational purposes. No real server logs were accessed.

### Files

- `task-3-log-analysis/generate_auth_log.sh` – Generates the sample authentication log.
- `task-3-log-analysis/auth.log` – Generated sample authentication log.
- `task-3-log-analysis/log-analysis.md` – Findings, commands, evidence, and brute-force pattern analysis.

### How to Repeat

```bash
cd task-3-log-analysis
./generate_auth_log.sh
grep "Failed password" auth.log
grep -c "Failed password" auth.log
grep "Accepted" auth.log
