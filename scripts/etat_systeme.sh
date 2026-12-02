#!bin/bash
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


