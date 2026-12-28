# User Account and Sudo Access Review

## Client
UrbanNest Realty

## Purpose
This review explains how to identify Linux user accounts and check which users have administrative privileges.

## 1. List User Accounts

Command:

```bash
cat /etc/passwd
```

Purpose: Displays the local user account information.

## 2. Check Sudo Group Members

Command:

```bash
getent group sudo
```

Purpose: Displays users who belong to the sudo group.

## 3. Check Current User Permissions

Command:

```bash
sudo -l
```

Purpose: Displays the sudo permissions available to the current user.

## 4. Security Recommendations

- Give accounts only to authorised employees.
- Allow sudo access only to approved administrators.
- Avoid shared employee accounts.
- Remove unused accounts after approval.
- Review administrative permissions regularly.

## 5. Expected Safe Result

Only authorised users should have administrative privileges. Unnecessary accounts and excessive permissions should be reviewed.

## Disclaimer

This is a documentation-based review using sample project data. No real UrbanNest Realty server was accessed.
