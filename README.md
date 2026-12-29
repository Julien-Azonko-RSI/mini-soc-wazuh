# Mini-SOC Wazuh — détection et investigation Linux

Laboratoire défensif reproductible autour de Wazuh sur Ubuntu Server 24.04 LTS.

> **État :** structure et procédures de laboratoire. Les résultats et captures ne seront présentés comme réels qu'après exécution et vérification.

## Objectifs
- Collecter les journaux d'authentification Linux.
- Étudier trois scénarios : tentatives SSH répétées, événements sudo et modification de fichiers.
- Configurer la surveillance d'intégrité FIM.
- Réaliser le triage, l'investigation, la qualification et le rapport d'incident.
- Mesurer les délais de détection à partir des horodatages réels.

## Architecture
Machine hôte Windows 11 (12 Go RAM) et VMware Workstation. Une VM Ubuntu Server 24.04 en réseau host-only héberge Wazuh all-in-one (manager, indexer, dashboard) et l'agent local. Les tests SSH sont lancés depuis l'hôte vers la VM. L'allocation mémoire proposée (jusqu'à 8 Go à la VM) est à ajuster selon les mesures réelles. Créer un snapshot avant les scénarios.

Voir [architecture](docs/01-architecture.md) et [mise en place](docs/02-mise-en-place-lab.md).

## Scénarios
| Scénario | Événement | Référence ATT&CK indicative |
|---|---|---|
| A | Échecs SSH répétés | T1110 |
| B | Utilisation de sudo et changements de privilèges | T1548.003 selon les faits |
| C | Modification/suppression d'un fichier surveillé | T1565.001 selon les faits |

Les mappings ATT&CK sont des hypothèses de catégorisation à justifier par les preuves, pas une preuve automatique de malveillance.

## Structure
- `docs/` : architecture, installation, modèle de menace, investigation, indicateurs et limites.
- `configs/` : extraits de configuration, règles locales et procédure FIM.
- `scripts/` : scénarios et remise à zéro.
- `investigations/` : fiches d'analyse.
- `rapports/` : modèle de rapport d'incident.
- `metriques/` : gabarit de mesures.
- `captures/` : captures authentiques et anonymisées.

## Démarrage
1. Suivre [docs/02-mise-en-place-lab.md](docs/02-mise-en-place-lab.md).
2. Installer Wazuh en suivant la documentation officielle : https://documentation.wazuh.com/current/quickstart.html
3. Vérifier manager, indexer, dashboard et agent local.
4. Configurer la collecte de `/var/log/auth.log` et FIM.
5. Valider les règles avec `wazuh-logtest` avant les essais.
6. Exécuter les scénarios uniquement dans le réseau isolé.
7. Compléter les investigations et renseigner les métriques réelles.

## Sécurité et limites
Aucun secret, mot de passe, jeton ou journal contenant des données personnelles ne doit être publié. Ce prototype ne représente pas un SOC de production : un seul endpoint, agent et composants centraux cohébergés, règles statiques, pas d'EDR ni de réponse automatisée.

Aucun résultat chiffré n'est présumé. Les métriques restent à renseigner après les essais. Voir [metriques/mesures.csv](metriques/mesures.csv) et [limites](docs/06-limites.md).

## Licence
MIT — voir [LICENSE](LICENSE).
