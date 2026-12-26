# Task 3: Linux Authentication Log Analysis

## Client
UrbanNest Realty

## Objective
Analyze a sample authentication log to identify failed SSH login attempts and suspicious login patterns.

## Tool Used
Linux grep, awk, sort and uniq commands.

## Total Failed Login Attempts
7

## IP Address Analysis

| IP Address | Failed Attempts |
|---|---:|
| 203.0.113.45 | 5 |
| 198.51.100.22 | 2 |

## Findings

1. IP address 203.0.113.45 generated five failed login attempts.
2. IP address 198.51.100.22 generated two failed login attempts.
3. Multiple usernames were attempted from 203.0.113.45.
4. Repeated failed attempts indicate a possible brute-force pattern.
5. Successful login entries were also present in the sample log.

## Recommendations

1. Monitor repeated failed SSH login attempts.
2. Use SSH key-based authentication.
3. Disable direct root SSH login.
4. Use strong passwords and unique user accounts.
5. Consider rate limiting or an appropriate intrusion prevention tool.
6. Review authentication logs regularly.

## Conclusion

The sample authentication log contains seven failed login attempts from two IP addresses. The repeated attempts from 203.0.113.45 indicate suspicious login activity that should be investigated.

Note: This analysis uses a generated sample log and does not involve a real server.
## Commands Used for Verification

### 1. Count Failed Login Attempts

Command:
grep -c "Failed password" auth.log

Output:
7

### 2. Identify Failed Login Entries

Command:
grep "Failed password" auth.log

Purpose:
Displays all failed SSH login attempts.

### 3. Count Failed Attempts by IP Address

Command:
grep "Failed password" auth.log | awk '{print $(NF-3)}' | sort | uniq -c

Output:
5 203.0.113.45
2 198.51.100.22

### 4. Identify Successful Logins

Command:
grep "Accepted password" auth.log

Output:
2 successful login entries.

## Final Observation

The sample log shows repeated failed login attempts from one IP address within a short period. This is a possible brute-force pattern and should be investigated by the system administrator.
