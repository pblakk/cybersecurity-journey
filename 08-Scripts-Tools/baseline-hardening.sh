#!/bin/bash
# Name: Tyrone Pardner
# Date: August 10, 2026
# Course: CYB 300 System and Communication Security
# Purpose: Automated baseline hardening script for relocated assets

# Requirement 1: Rename computer to First Initial_Last Name
sudo hostnamectl set-hostname T_Pardner

# Requirement 2: Change time zone to Denver, Colorado
sudo timedatectl set-timezone America/Denver

# Requirement 3: Get a list of running processes
ps aux

# Requirement 4: Set idle lock time for screensaver to 3 minutes (180 seconds)
xset s 180 180

# Requirement 5: Send the last 50 entries in /var/log/syslog to SecurityLog_LastName.txt
sudo tail -n 50 /var/log/syslog > SecurityLog_Pardner.txt

echo "Baseline hardening complete."
