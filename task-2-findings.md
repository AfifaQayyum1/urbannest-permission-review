# Task 2: Linux File Permissions Review

## Client
UrbanNest Realty

## Objective
Review the permissions of a sample Linux server directory and identify security weaknesses.

## Method
Used the Linux command:

ls -lR sample-server

This command displayed permissions, owners, groups and files recursively.

## Findings

### 1. World-writable directories
The following directories have 777 permissions:
- sample-server/finance/
- sample-server/archive/dropbox/
- sample-server/clients/incoming/

Risk: All users with access to the server can modify these directories.

### 2. Sensitive client information
The following files have 644 permissions:
- clients/client-register.txt
- clients/id-scans.txt

Risk: Other users can read these files. Sensitive client information should have restricted access.

### 3. Employee information
employees/staff-notes.txt has 644 permissions.

Risk: Other users can read employee notes.

### 4. Finance records
finance/payment-records.txt has 640 permissions.

Finding: Access is restricted to the owner and group.

### 5. Property listings
properties/property-listings.txt has 640 permissions.

Finding: Access is restricted to the owner and group.

### 6. Ownership issue
employees/staff-notes.txt belongs to nobody:nogroup.

Risk: The ownership should be checked to ensure the correct employee or service account manages this file.

## Recommendations
1. Remove unnecessary world-writable permissions.
2. Restrict access to client ID scans and records.
3. Review directory ownership and group membership.
4. Apply least-privilege access.
5. Audit permissions regularly.

## Conclusion
The sample server contains several weak permissions, particularly world-writable directories and readable client information. These should be corrected before using the server for real business data.

Note: This review was performed on a generated practice server, not a real client system.
