#!/bin/bash

# UrbanNest Realty - Sample Authentication Log Generator
# All usernames, IP addresses and events are fictional.

LOG_FILE="auth.log"

cat > "$LOG_FILE" << 'EOF'
Dec 27 09:10:12 urbannest sshd[1201]: Accepted password for admin from 192.0.2.10 port 51001 ssh2
Dec 27 09:15:20 urbannest sshd[1202]: Failed password for invalid user test from 203.0.113.45 port 51002 ssh2
Dec 27 09:15:25 urbannest sshd[1203]: Failed password for invalid user test from 203.0.113.45 port 51003 ssh2
Dec 27 09:15:30 urbannest sshd[1204]: Failed password for admin from 203.0.113.45 port 51004 ssh2
Dec 27 09:15:35 urbannest sshd[1205]: Failed password for admin from 203.0.113.45 port 51005 ssh2
Dec 27 09:15:40 urbannest sshd[1206]: Failed password for admin from 203.0.113.45 port 51006 ssh2
Dec 27 09:16:00 urbannest sshd[1207]: Accepted publickey for admin from 192.0.2.10 port 51007 ssh2
Dec 27 09:20:10 urbannest sshd[1208]: Failed password for user1 from 198.51.100.22 port 51008 ssh2
Dec 27 09:20:15 urbannest sshd[1209]: Failed password for user1 from 198.51.100.22 port 51009 ssh2
EOF

echo "Sample authentication log generated successfully."
echo "File created: $LOG_FILE"
