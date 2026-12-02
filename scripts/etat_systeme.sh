#!/bin/bash
# Usage, ./etat_systeme.sh <nom du dossier à mettre en argument>
# Exemple, ./etat_systeme.sh </nomdudossier>

# 1. Le dossier de destination est passé en premier argument
if [[ $# -ne 1 ]]; then
    echo "Usage, $0 dossier de destination"
    exit 1
fi

dossier="$1"

# 2. Le dossier doit exister et être accessible en écriture
if [[ ! -d "$dossier" ]]; then
    echo "Erreur, le dossier $dossier n'existe pas."
    exit 2
fi

if [[ ! -w "$dossier" ]]; then
    echo "Erreur, le dossier $dossier n'est pas accessible en écriture."
    exit 3
fi

# 3. Nom du rapport horodate, etat_AAAAMMJJ_HHMMSS.txt
horodatage=$(date +"%Y%m%d_%H%M%S")
rapport="$dossier/etat_$horodatage.txt"

# Premiere ligne avec > (crée le fichier), toutes les autres avec >>
echo "--- Rapport d'état du système ---" > "$rapport"
echo "" >> "$rapport"

# Rapport - Identification
echo "--- Identification ---" >> "$rapport"
echo "Nom d'hote : $(hostname)" >> "$rapport"
echo "Utilisateur : $(whoami)" >> "$rapport"
echo "Date : $(date +"%Y-%m-%d %H:%M:%S")" >> "$rapport"
echo "Architecture : $(uname -m)" >> "$rapport"
echo "" >> "$rapport"

# Rapport - Système
echo "--- Système ---" >> "$rapport"
echo "Version du noyau : $(uname -r)" >> "$rapport"
echo "Temps de fonctionnement : $(uptime -p)" >> "$rapport"
echo "" >> "$rapport"

# Rapport - Ressources
echo "--- Ressources ---" >> "$rapport"
echo "Espace disque : " >> "$rapport"
df -h / >> "$rapport"
echo "Memoire :" >> "$rapport"
free -h >> "$rapport"
echo "" >> "$rapport"

# Rapport - Réseau
echo "--- Réseau ---" >> "$rapport"
echo "Adresses IP : $(hostname -I)" >> "$rapport"

# La passerelle est le 3e mot de la ligne.
passerelle=$(ip route | grep default | head -1 | cut -d' ' -f3)
echo "Passerelle : $passerelle" >> "$rapport"

echo "Serveurs DNS :" >> "$rapport"
grep nameserver /etc/resolv.conf >> "$rapport"
echo "" >> "$rapport"

# Rapport - Connectivité
# Un seul ping (-c 1), on supprime l'affichage.
echo "--- Connectivité ---" >> "$rapport"

if [[ -n "$passerelle" ]] && ping -c 1 "$passerelle" > /dev/null 2>&1; then
    echo "Passerelle, Oui" >> "$rapport"
else
    echo "Passerelle, Echec" >> "$rapport"
fi

if ping -c 1 8.8.8.8 > /dev/null 2>&1; then
    echo "Internet, Oui" >> "$rapport"
else
    echo "Internet, Echec" >> "$rapport"
fi

if getent hosts www.google.com > /dev/null 2>&1; then
    echo "DNS, Oui" >> "$rapport"
else
    echo "DNS, Echec" >> "$rapport"
fi
echo "" >> "$rapport"

echo "--- Processus (5 plus gros consommateurs de memoire) ---" >> "$rapport"
ps aux --sort=-%mem | head -6 >> "$rapport"

echo "Rapport cree, $rapport"

# Si 0 est retourné, c'est un succès.
exit 0
