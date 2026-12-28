# Task 4: SSH and User Account Security Checklist

## Client
UrbanNest Realty

## 1. SSH Security Settings

Check the following settings in `/etc/ssh/sshd_config`:

| Setting | Recommended Value | Purpose |
|---|---|---|
| PermitRootLogin | no | Prevent direct root login |
| PasswordAuthentication | no | Prefer SSH key authentication |
| PubkeyAuthentication | yes | Allow SSH key authentication |
| MaxAuthTries | 3 | Limit login attempts |
| PermitEmptyPasswords | no | Prevent empty-password logins |
| X11Forwarding | no | Disable unnecessary X11 forwarding |
| Port | 22 (default) | Keep port 22 to avoid unnecessary changes. If the client approves an alternative such as 2222, update firewall rules and SSH client configurations too. |

## 2. User Account Review

Commands to review Linux users and sudo access:

```bash
cat /etc/passwd
```

Lists local user accounts.

```bash
getent group sudo
```

Shows members of the sudo group.

```bash
sudo -l
```

Shows the current user's permitted sudo commands.

### Safe Result

- Only authorised employees have accounts.
- Only approved administrators have sudo access.
- No unnecessary or unknown accounts remain.
- Each employee uses an individual account.

## 3. Recommended Actions

- Disable direct root SSH login.
- Prefer SSH key authentication.
- Review sudo group membership regularly.
- Remove unused accounts after approval.
- Monitor authentication logs.
- Keep the SSH service updated.

## 4. Project Disclaimer

All server listings and log examples in this project are invented sample data. No real UrbanNest Realty server was accessed or tested.
### Exact SSH Configuration Lines

PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
MaxAuthTries 3
PermitEmptyPasswords no
X11Forwarding no
