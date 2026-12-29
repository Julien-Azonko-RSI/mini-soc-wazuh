# FIM — /opt/secure

Préparer le fichier :
```bash
sudo install -d -m 0750 /opt/secure
echo 'parametre=initial' | sudo tee /opt/secure/config.txt
sudo chmod 0640 /opt/secure/config.txt
```

Ajouter /opt/secure au bloc syscheck existant de l'agent selon les options supportées par la version Wazuh installée. Redémarrer l'agent et attendre le scan de référence. Modifier ensuite le fichier dans le scénario C et relever l'événement syscheck ainsi que le diff s'il est disponible. Vérifier le comportement réel : le temps de détection dépend de la configuration et du système de fichiers.
