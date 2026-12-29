#!/usr/bin/env bash
# Réinitialise uniquement le fichier de test FIM ; ne supprime aucun compte.
set -euo pipefail
sudo install -d -m 0750 /opt/secure
printf 'parametre=initial\n' | sudo tee /opt/secure/config.txt >/dev/null
sudo chmod 0640 /opt/secure/config.txt
echo "Fichier de test réinitialisé : $(date -Is). Attendre le scan de référence."
