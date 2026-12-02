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
