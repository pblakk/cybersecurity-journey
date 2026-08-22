#!/bin/bash
# Name: Tyrone Pardner
# Date: 9 August 2026
# Course: CYB 300 System and Communication Security

# Variable declaration and usage: network prefix and output file are declared once and reused throughout the script
network="192.168.0"
outputfile="ping.txt"

# Clear any previous results before this run
> "$outputfile"

# Repetition structure: for loop iterates through all possible host addresses (1-254) on the network
for i in $(seq 1 254)
do
    # Variable declaration and usage: the full IP address is rebuilt from the network variable on each iteration
    ip="$network.$i"

    # Compound conditional statement: checks that the last octet is odd (i % 2 != 0)
    # AND that the host actually responds to a single ping, joined with &&
    if (( i % 2 != 0 )) && ping -c 1 -W 1 "$ip" &> /dev/null; then
        echo "$ip" >> "$outputfile"
        echo "$ip is reachable and has an odd-numbered address"
    fi
done

echo "Scan complete. Results saved to $outputfile"
