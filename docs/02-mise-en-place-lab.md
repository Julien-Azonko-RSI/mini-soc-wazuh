# 02 — Mise en place du laboratoire

## Prérequis
Windows 11, 12 Go RAM, VMware Workstation, virtualisation activée et image Ubuntu Server 24.04 LTS. Prévoir une VM à 2 vCPU et une allocation mémoire ajustable (jusqu'à 8 Go selon la charge).

## Préparer Ubuntu
Après installation, vérifier :
```bash
hostnamectl
ip -br addr
free -h
df -h
timedatectl
```

Configurer l'interface VMware en Host-only. Vérifier l'adresse réelle avec `ip -br addr`. Ne pas exposer les services du laboratoire sur Internet.

## Installer Wazuh
Suivre la procédure officielle correspondant à la version choisie : https://documentation.wazuh.com/current/quickstart.html. L'installation all-in-one regroupe manager, indexer et dashboard. Vérifier l'état des services et la consommation mémoire après installation.

## Agent local et journaux
Installer/enregistrer l'agent local conformément à la documentation Wazuh et confirmer son état actif dans le dashboard. Ubuntu utilise souvent `/var/log/auth.log` lorsque rsyslog est installé ; confirmer que le fichier existe et reçoit des événements :
```bash
sudo test -f /var/log/auth.log && sudo tail -n 20 /var/log/auth.log
```
Fusionner l'extrait de `configs/ossec-agent-ajouts.conf` dans la configuration de l'agent, sans dupliquer les blocs XML existants.

## FIM et règles
Créer le fichier de test selon `configs/fim-opt-secure.md`. Adapter le bloc syscheck existant. Les règles de `configs/local_rules.xml` sont une base à valider sur la version installée avec `wazuh-logtest`. Vérifier les SID et champs décodés avant tout rejeu.

## Snapshot et critères
Créer un snapshot VMware après validation. Checklist : dashboard accessible sur réseau prévu, composants actifs, agent connecté, événements SSH visibles, FIM fonctionnel, snapshot créé.
