#!/bin/bash
if [[ $# -ne 1 ]]; then
    echo "Erreur : il faut un dossier en argument"
    exit 1
fi

if [[ ! -d "$1" ]]; then
    echo "Erreur : le dossier n'existe pas"
    exit 1
fi

if [[ ! -w "$1" ]]; then
    echo "Erreur : dossier non accessible en ecriture"
    exit 1
fi


horodatage=$(date +"%Y%m%d_%H%M%S")
rapport="$1/etat_${horodatage}.txt"

ip -br a
passerelle=$(ip route | awk '/default/ {print $3}')
dns=$(grep "^nameserver" /etc/resolv.conf | awk '{print $2}')



if [[ -n "$passerelle" ]] && ping -c 1 -W 2 "$passerelle" > /dev/null 2>&1; then
    etat_gw="OK"
else
    etat_gw="KO"
fi

if ping -c 1 -W 2 1.1.1.1 > /dev/null 2>&1; then
    etat_net="OK"
else
    etat_net="KO"
fi

if ping -c 1 -W 2 debian.org > /dev/null 2>&1; then
    etat_dns="OK"
else
    etat_dns="KO"
fi


ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6



echo "=== IDENTIFICATION ===" > "$rapport"
echo "Hote : $(hostname)" >> "$rapport"
echo "Utilisateur : $(whoami)" >> "$rapport"
echo "Date : $(date)" >> "$rapport"
echo "Architecture : $(uname -m)" >> "$rapport"


echo "=== SYSTEME ===" >> "$rapport"
echo "Noyau : $(uname -r)" >> "$rapport"
echo "Uptime : $(uptime -p)" >> "$rapport"


echo "=== RESOURCES ===" >> "$rapport"
df -h >> "$rapport"
free -h >> "$rapport"


echo "=== RESEAU ===" >> "$rapport"
ip -br a >> "$rapport"
passerelle=$(ip route | awk '/default/ {print $3}')
dns=$(grep "^nameserver" /etc/resolv.conf | awk '{print $2}')
echo "Passerelle : $passerelle" >> "$rapport"
echo "DNS :" >> "$rapport"
echo "$dns" >> "$rapport"

echo "" >> "$rapport"


echo "=== CONNECTIVITE ===" >> "$rapport"

if [[ -n "$passerelle" ]] && ping -c 1 -W 2 "$passerelle" > /dev/null 2>&1; then
    echo "Passerelle : OK" >> "$rapport"
else
    echo "Passerelle : KO" >> "$rapport"
fi

if ping -c 1 -W 2 1.1.1.1 > /dev/null 2>&1; then
    echo "Internet (1.1.1.1) : OK" >> "$rapport"
else
    echo "Internet (1.1.1.1) : KO" >> "$rapport"
fi

if ping -c 1 -W 2 debian.org > /dev/null 2>&1; then
    echo "DNS (debian.org) : OK" >> "$rapport"
else
    echo "DNS (debian.org) : KO" >> "$rapport"
fi

echo "" >> "$rapport"


echo "=== PROCESSUS (TOP 5 MEMOIRE) ===" >> "$rapport"
ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6 >> "$rapport"

if [[ ! -s "$rapport" ]]; then
    echo "Erreur : le rapport n'a pas pu etre cree"
    exit 1
fi

echo "$rapport"
exit 0















if [[ ! -s "$rapport" ]]; then
    echo "Erreur : rapport vide ou non cree"
    exit 1
fi

echo "$rapport"
exit 0








