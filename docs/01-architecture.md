# 01 — Architecture

Le laboratoire comprend un hôte Windows 11 (12 Go RAM) et une VM Ubuntu Server 24.04 LTS sous VMware. La VM héberge Wazuh all-in-one (manager, indexer, dashboard) et l'agent local. L'hôte lance les tests SSH via un réseau host-only.

```mermaid
flowchart LR
 H["Hôte Windows<br/>scripts"] -->|"SSH host-only"| VM["Ubuntu Server 24.04"]
 subgraph VM
  LOG["auth.log / sudo"] --> AG["Wazuh Agent"]
  FIM["/opt/secure — FIM"] --> AG
  AG --> M["Wazuh Manager"]
  M --> I["Wazuh Indexer"] --> D["Dashboard"]
 end
 D --> ANA["Analyste SOC — triage, investigation, rapport"]
```

## Ressources et réseau
Configuration initiale proposée : 2 vCPU et jusqu'à 8 Go RAM pour la VM. Cette valeur est à ajuster selon la consommation observée. Utiliser le réseau VMware Host-only, une adresse stable dans le sous-réseau choisi et ne pas exposer SSH ou le dashboard sur Internet. L'adresse 192.168.56.10 est un exemple, à remplacer par l'adresse réelle.

## Contrôles
Vérifier l'état des services, la connexion de l'agent, la collecte auth.log et les événements FIM. Créer un snapshot avant les scénarios. L'agent et le manager étant cohébergés, ce laboratoire ne simule pas une architecture multi-serveurs.
