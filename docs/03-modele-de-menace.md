# 03 — Modèle de menace

## Actifs
- Comptes locaux et authentification SSH.
- Configuration sudo et privilèges.
- Fichiers de test sous /opt/secure.
- Journaux système et événements Wazuh.

## Scénarios
| Scénario | Comportement observé | Risque potentiel | Preuves |
|---|---|---|---|
| A — SSH | Échecs répétés | Tentative de deviner des identifiants | auth.log, alertes |
| B — sudo | Commandes élevées ou changement de droits | Élévation non autorisée | journaux sudo, groupes, sudoers |
| C — FIM | Modification/suppression de fichier | Altération de données/configuration | syscheck, diff, journaux corrélés |

## Hypothèses et limites
Les activités sont autorisées et limitées au laboratoire. Les horloges doivent être synchronisées. Une alerte constitue un signal à investiguer, pas une preuve d'incident.

Références ATT&CK indicatives : T1110, T1548.003 et T1565.001. Le mapping doit être justifié par les observations. Hors périmètre : mouvement latéral, malware, exploitation, exfiltration, analyse mémoire et réponse automatisée.
