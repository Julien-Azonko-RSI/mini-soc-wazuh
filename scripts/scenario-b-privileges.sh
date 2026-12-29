#!/usr/bin/env bash
# À exécuter sur la VM avec un compte standard autorisé à utiliser sudo.
set -euo pipefail
if [[ $EUID -eq 0 ]]; then echo "Exécuter avec un compte standard, pas directement en root."; exit 1; fi
echo "Début : $(date -Is)"
sudo -k
sudo -v
sudo id
id
sudo find /etc/sudoers.d -maxdepth 1 -type f -printf '%f\n' 2>/dev/null || true
echo "Fin : $(date -Is)"
echo "Documenter les changements de privilèges séparément sur un compte de test dédié."
