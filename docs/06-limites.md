# 06 — Limites

- Un seul serveur et un seul agent local : pas de visibilité multi-endpoints.
- Agent et composants centraux cohébergés : une panne affecte collecte et analyse.
- FIM limité aux chemins configurés.
- Détection fondée sur des règles statiques, sans modèle comportemental calibré.
- Pas d'EDR, d'analyse mémoire ni de réponse automatisée.
- FIM ne prouve pas seul l'identité de l'auteur ; corrélation nécessaire avec d'autres journaux.
- Résultats dépendants de la version Wazuh et de la configuration.
- Des essais courts ne représentent pas un taux de faux positifs en production.

Ces limites doivent être exposées dans le rapport et lors de la présentation.
