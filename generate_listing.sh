#!/usr/bin/env bash

set -e

BASE="sample-server"

mkdir -p "$BASE"/{clients,properties,finance,employees,archive}
mkdir -p "$BASE/clients/incoming"
mkdir -p "$BASE/archive/dropbox"

# Create sample files
touch "$BASE/clients/client-register.txt"
touch "$BASE/clients/id-scans.txt"
touch "$BASE/properties/property-listings.txt"
touch "$BASE/finance/payment-records.txt"
touch "$BASE/employees/staff-notes.txt"
touch "$BASE/archive/old-records.txt"

# Set normal starting permissions
chmod 750 "$BASE/clients" "$BASE/finance" "$BASE/employees" "$BASE/archive"
chmod 755 "$BASE/properties"
chmod 750 "$BASE/clients/incoming" "$BASE/archive/dropbox"
chmod 640 "$BASE"/clients/*.txt
chmod 640 "$BASE"/properties/*.txt
chmod 640 "$BASE"/finance/*.txt
chmod 640 "$BASE"/employees/*.txt
chmod 640 "$BASE"/archive/*.txt

# Introduce intentional permission risks
chmod 644 "$BASE/clients/client-register.txt"
chmod 644 "$BASE/clients/id-scans.txt"
chmod 777 "$BASE/clients/incoming"
chmod 777 "$BASE/finance"
chmod 777 "$BASE/archive/dropbox"

# Demonstrate incorrect ownership
sudo chown nobody:nogroup "$BASE/employees/staff-notes.txt"

# Display the generated server listing
echo "UrbanNest Realty - Sample Server Listing"
echo "All names and data are fictional."
ls -lR "$BASE"
