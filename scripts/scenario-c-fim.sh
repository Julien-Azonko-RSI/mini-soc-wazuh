#!/usr/bin/env bash
# À exécuter sur la VM de laboratoire après préparation du fichier et scan de référence.
set -euo pipefail
FICHIER="/opt/secure/config.txt"
if [[ ! -f "$FICHIER" ]]; then echo "Préparer d'abord le fichier via configs/fim-opt-secure.md"; exit 1; fi
echo "Début : $(date -Is)"
sudo cat "$FICHIER"
read -r -p "Après validation du scan de référence, Entrée pour modifier le fichier..."
echo "parametre=modifie-pendant-le-test" | sudo tee "$FICHIER" >/dev/null
echo "Modification effectuée : $(date -Is)"
