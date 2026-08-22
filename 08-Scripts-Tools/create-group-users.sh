#!/bin/bash
# Name: Tyrone Pardner
# Date: August 9, 2026
# Course: CYB 300 - Networking and Security

# Create the three required groups
groupadd HumanResources
groupadd Finance
groupadd Sales

# Variable declaration and usage: password is declared once and reused for every account created below
password='NewP@$$w0rd'

# Repetition structure: for loop iterates through all 12 users to automate account creation
for i in $(seq 1 12)
do
    # Variable declaration and usage: username is built dynamically on each loop iteration
    username="user$i"

    # Compound conditional statement: uses >= and <= joined with && to determine
    # which group this user number falls into (users 1-4 = HR, 5-8 = Finance, 9-12 = Sales)
    if (( i >= 1 && i <= 4 )); then
        group="HumanResources"
    elif (( i >= 5 && i <= 8 )); then
        group="Finance"
    elif (( i >= 9 && i <= 12 )); then
        group="Sales"
    fi

    useradd -m -g "$group" "$username"
    echo "$username:$password" | chpasswd

    echo "Created $username in group $group"
done
