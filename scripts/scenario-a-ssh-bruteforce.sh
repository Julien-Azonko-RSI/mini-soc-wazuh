#!/usr/bin/env bash
# À lancer depuis l'hôte vers l'IP host-only de la VM de laboratoire.
# Usage: bash scenario-a-ssh-bruteforce.sh 192.168.56.10
set -euo pipefail
CIBLE="${1:?Usage: $0 IP_DE_LA_VM}"
COMPTES=(admin root test alice)
TENTATIVES=12
echo "Début : $(date -Is) — cible : $CIBLE"
for i in $(seq 1 "$TENTATIVES"); do
  u="${COMPTES[$(( (i-1) % ${#COMPTES[@]} ))]}"
  # Aucun mot de passe testé ; BatchMode empêche l'interaction.
  ssh -o BatchMode=yes -o PreferredAuthentications=publickey -o StrictHostKeyChecking=accept-new -o ConnectTimeout=3 "$u@$CIBLE" true || true
  echo "Tentative $i/$TENTATIVES — compte $u — $(date -Is)"
  sleep 2
done
echo "Fin : $(date -Is)"
