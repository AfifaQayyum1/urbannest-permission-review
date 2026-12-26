UrbanNest Realty – Security Findings

Entry| Permission| Risk| Suggested Fix
clients/client-register.txt| -rw-r--r-- (644)| Other users can read client records.| "chmod 640 sample-server/clients/client-register.txt"
clients/id-scans.txt| -rw-r--r-- (644)| Other users can access sensitive ID scan files.| "chmod 640 sample-server/clients/id-scans.txt"
clients/incoming| drwxrwxrwx (777)| Everyone can create, delete and modify files in this folder.| "chmod 750 sample-server/clients/incoming"
finance| drwxrwxrwx (777)| Everyone can modify files and folders in the finance directory.| "chmod 750 sample-server/finance"
archive/dropbox| drwxrwxrwx (777)| Everyone can add, delete and modify archived files.| "chmod 750 sample-server/archive/dropbox"
employees/staff-notes.txt| -rw-r----- (640)| The file is owned by nobody:nogroup instead of the intended account.| "sudo chown windowsafifa:windowsafifa sample-server/employees/staff-notes.txt"
properties| drwxr-xr-x (755)| Other users can list and access the directory.| "chmod 750 sample-server/properties"

All data and names in this project are fictional and created for cybersecurity practice.
