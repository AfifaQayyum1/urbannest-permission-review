# Task 4: SSH and User Account Security Checklist

## Client
UrbanNest Realty

## SSH Security Settings

| Setting | Recommended Value | Purpose |
|---|---|---|
| PermitRootLogin | no | Prevent direct root login |
| PasswordAuthentication | no | Use SSH key authentication |
| PubkeyAuthentication | yes | Allow SSH key authentication |
| MaxAuthTries | 3 | Limit authentication attempts |
| PermitEmptyPasswords | no | Prevent empty passwords |
| X11Forwarding | no | Disable unnecessary X11 forwarding |

## User Account Checklist

1. Create individual accounts for employees.
2. Avoid sharing user passwords.
3. Remove unused accounts.
4. Give users only the permissions they need.
5. Review group memberships regularly.
6. Protect sensitive client and financial files.
7. Check authentication logs for suspicious activity.

## Implementation Notes

Before changing SSH settings:
- Keep an existing administrative session open.
- Confirm key-based access works.
- Back up the SSH configuration.
- Test the configuration before applying changes.
- Ask an authorized administrator to approve changes.

Note: These are recommendations for the sample server. No real SSH server was modified.
## Exact SSH Configuration Recommendations

The following settings should be reviewed in the SSH server configuration file:

Configuration file:
`/etc/ssh/sshd_config`

Recommended settings:

```text
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
MaxAuthTries 3
PermitEmptyPasswords no
X11Forwarding no
