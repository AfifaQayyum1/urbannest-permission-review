# UrbanNest Realty – Office Security Guide

## Introduction

This guide explains simple security practices for protecting company files and Linux server accounts.

## Top Three Security Risks

### 1. Weak File Permissions

The project permission review found overly open permissions in several shared folders, including clients/incoming, finance, archive/dropbox and properties. See findings.md for details.

**Risk:** Unauthorised users may access or modify confidential files.

**Solution:**
- Give access only to authorised employees.
- Use appropriate file and folder permissions.
- Review permissions regularly.

### 2. SSH Login Security

Unsafe SSH settings may allow unnecessary login methods or direct root access.

**Risk:** Unauthorised users may attempt to access the server.

**Solution:**
- Disable direct root login.
- Prefer SSH key authentication.
- Limit authentication attempts.
- Keep SSH configuration secure.

### 3. Failed Login Attempts

The sample authentication log contains repeated failed login attempts from the same IP address.

**Risk:** Repeated attempts may indicate a brute-force login pattern.

**Solution:**
- Review authentication logs regularly.
- Investigate unusual login activity.
- Restrict access to authorised users.
- Report suspicious activity to the IT administrator.

## Daily Security Recommendations

1. Never share employee passwords.
2. Use individual user accounts.
3. Give employees access only to necessary folders.
4. Review administrator permissions.
5. Keep important files backed up.
6. Report unusual login activity.

## Conclusion

Basic security practices can help UrbanNest Realty protect client documents, property records and office information.

**Disclaimer:** This guide is based on invented sample data. No real company server was tested.
