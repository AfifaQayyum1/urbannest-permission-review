UrbanNest Realty – Permission Review

Project Overview

This project demonstrates Linux file and directory permission review for a fictional real estate office.

All folder names, file names and sample data are invented. No real personal information is used.

Files

- "generate_listing.sh" – Bash script that creates the sample server folder structure and displays permissions using "ls -l".
- "findings.md" – Security findings, risks and suggested fixes.

How to Run

chmod +x generate_listing.sh
./generate_listing.sh

Security Review

The generated listing was reviewed to identify:

- World-readable client files.
- World-writable directories.
- Incorrect file ownership.

Suggested permission and ownership fixes are documented in "findings.md".
