#!/bin/bash

# Liste des IPs à scanner (exemple)
IPS=("192.168.1.10" "192.168.1.15")

# Fichier de sortie
OUTPUT="scan_report.txt"
echo "Rapport de scan - $(date)" > $OUTPUT

# Scanner chaque IP
for IP in "${IPS[@]}"
do
echo "Scanning $IP..." >> $OUTPUT
nmap -sS $IP >> $OUTPUT
echo "------------------------" >> $OUTPUT
done

echo "Scan terminé. Résultat dans $OUTPUT"
