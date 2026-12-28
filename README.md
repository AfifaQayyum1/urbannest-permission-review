# UrbanNest Realty – Linux Command-Line Security Review

**Intern:** Afifa Qayyum  
**Client:** UrbanNest Realty (Fictional)  
**Technology:** Cyber Security  
**Project Duration:** 24 December 2026 – 05 January 2027  
**Level:** Beginner

## Project Overview

This project demonstrates a beginner-level Linux command-line security review using fictional server files and sample authentication logs.

No real company server was accessed or tested.

## Task 1: Linux Basics and Bandit

Practiced OverTheWire Bandit Levels 0–10 to learn Linux commands, file navigation, permissions, and basic command-line security concepts.

File: `Bandit-Levels.md`

## Task 2: File Permission Review

Created a fictional server directory structure and reviewed file and directory permissions.

Identified risks such as:
- Overly open permissions (777).
- Sensitive files with broad read access.
- Incorrect file ownership.

Files:
- `generate_listing.sh`
- `server-listing.txt`
- `permission-review.txt`
- `task-2-findings.md`
- `findings.md`

## Task 3: Log Analysis

Analyzed fictional SSH authentication logs using grep, awk, sort, and uniq.

Identified failed login attempts and reviewed successful login entries.

Files:
- `task-3-log-analysis/auth.log`
- `task-3-log-analysis/log-analysis.md`

## Task 4: SSH and User Account Security

Prepared recommendations for SSH configuration and user account management.

Reviewed:
- SSH security settings.
- Root login restrictions.
- Password and public-key authentication.
- User account and sudo access.
- Office security practices.

Files:
- `task-4-security-guide/ssh-security-checklist.md`
- `task-4-security-guide/user-account-review.md`
- `task-4-security-guide/office-security-guide.md`

## Tools and Commands

- Ubuntu Linux (WSL)
- Bash
- Git and GitHub
- grep, awk, sort, uniq
- chmod, chown, find, ls, stat

## Project Outcome

Completed a beginner-level Linux security review covering file permissions, authentication log analysis, SSH security, and user account recommendations.

All server data and logs are fictional sample data created for learning purposes.

## Recordings

**Ubuntu Demonstration:** [Watch UrbanNest Security Review](https://github.com/AfifaQayyum1/urbannest-permission-review/blob/main/UrbanNest-Security-Review.mp4)

**Project Walkthrough:** [Watch Complete Project Demonstration](https://github.com/AfifaQayyum1/urbannest-permission-review/blob/main/UrbanNest-Project-Walkthrough.mp4)
