# Task 3: Authentication Log Analysis

## Client
UrbanNest Realty

## Intern
Afifa Qayyum

## Objective
To identify failed SSH login attempts, detect repeated attempts from the same IP address, and check successful login records using grep and awk.

## 1. Sample Log Information

The auth.log file was generated using a Bash script.
All usernames, IP addresses, and log entries are fictional.

## 2. Total Failed Login Attempts

Command:

grep -c "Failed password" auth.log

Result:

7 failed login attempts.

## 3. Failed Login Evidence

Command:

grep "Failed password" auth.log

Evidence:

Dec 27 09:15:20 urbannest sshd[1202]: Failed password for invalid user test from 203.0.113.45 port 51002 ssh2
Dec 27 09:15:25 urbannest sshd[1203]: Failed password for invalid user test from 203.0.113.45 port 51003 ssh2
Dec 27 09:15:30 urbannest sshd[1204]: Failed password for admin from 203.0.113.45 port 51004 ssh2
Dec 27 09:15:35 urbannest sshd[1205]: Failed password for admin from 203.0.113.45 port 51005 ssh2
Dec 27 09:15:40 urbannest sshd[1206]: Failed password for admin from 203.0.113.45 port 51006 ssh2
Dec 27 09:20:10 urbannest sshd[1208]: Failed password for user1 from 198.51.100.22 port 51008 ssh2
Dec 27 09:20:15 urbannest sshd[1209]: Failed password for user1 from 198.51.100.22 port 51009 ssh2

## 4. Failed Attempts Per IP Address

Command:

awk '/Failed password/ {
for (i=1; i<=NF; i++)
if ($i=="from") count[$(i+1)]++
}
END {
for (ip in count)
print ip, count[ip]
}' auth.log

Results:

203.0.113.45 - 5 attempts
198.51.100.22 - 2 attempts

## 5. Brute-Force Pattern

IP address 203.0.113.45 generated five failed login attempts within a short period.

The repeated attempts against invalid user test and admin indicate a possible brute-force pattern.

## 6. Successful Login Analysis

Command:

grep "Accepted" auth.log

Evidence:

Dec 27 09:10:12 urbannest sshd[1201]: Accepted password for admin from 192.0.2.10 port 51001 ssh2
Dec 27 09:16:00 urbannest sshd[1207]: Accepted publickey for admin from 192.0.2.10 port 51007 ssh2

Finding:

Two successful login records were found.
Neither successful login came from 203.0.113.45.

## 7. Conclusion

The analysis identified seven failed SSH login attempts from two IP addresses.

The address 203.0.113.45 showed the strongest suspicious pattern, with five repeated failed attempts.

All findings are based on fictional sample data created for this educational project.

