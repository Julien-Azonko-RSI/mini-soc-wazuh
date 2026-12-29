# 05 — Indicateurs

| Indicateur | Définition | Source |
|---|---|---|
| Délai de détection | Horodatage alerte − premier événement | script et JSON Wazuh |
| Volume d'alertes | Nombre sur la fenêtre de test | export Wazuh |
| Faux positifs observés | Alertes non pertinentes / alertes examinées | investigations |
| Couverture | Scénarios avec alerte attendue / scénarios exécutés | fiches de test |
| Distribution des niveaux | Répartition des niveaux Wazuh | export JSON |

Répéter les scénarios dans des conditions documentées. Noter version, heures et règles actives. Définir le dénominateur avant de calculer un taux de faux positifs. Ne jamais inventer de valeurs ; renseigner `metriques/mesures.csv` après les essais.
