# Utilisation de la commande : ./etat_systeme.sh <dossier de destination>

# 1. Accepter un dossier de destination en argument
if [ "$#" -ne 1 ]; then
    echo "Erreur : il faut indiquer un dossier de destination." >&2
    echo "Usage : $0 <dossier_de_destination>" >&2
    exit 1
fi

DOSSIER="$1"

# 2. Vérifier que le dossier existe...
if [ ! -d "$DOSSIER" ]; then
    echo "Erreur : le dossier '$DOSSIER' n'existe pas." >&2
    exit 2
fi

# ... et qu'il est accessible en écriture
if [ ! -w "$DOSSIER" ]; then
    echo "Erreur : le dossier '$DOSSIER' n'est pas accessible en écriture." >&2
    exit 3
fi

# 3. Produire un fichier de rapport horodaté : etat_AAAAMMJJ_HHMMSS.txt
HORODATAGE="$(date +%Y%m%d_%H%M%S)"
RAPPORT="${DOSSIER%/}/etat_${HORODATAGE}.txt"

# Contenu minimal du rapport (à compléter avec les sections demandées)
{
    echo "Rapport d'état du système"
    echo "Date : $(date '+%d/%m/%Y %H:%M:%S')"
} > "$RAPPORT"

# Vérifier que le fichier a bien été créé
if [ ! -f "$RAPPORT" ]; then
    echo "Erreur : impossible de créer le rapport." >&2
    exit 4
fi

# 4. Afficher le chemin du rapport créé
echo "Rapport créé : $RAPPORT"

# 5. Retourner 0 en cas de succès
exit 0
