# Procédure d'installation — poste-collecte

Ce document décrit la mise en service complète du Raspberry Pi à partir d'une carte SD jusqu'à l'exécution du script `scripts/etat_systeme.sh`.

## 1. Préparer la carte SD

1. Insérer la carte SD vierge dans le lecteur du PC.
2. Ouvrir **Raspberry Pi Imager**.
3. Choisir le modèle de Raspberry Pi, puis sélectionner **Raspberry Pi OS Lite** (système sans interface graphique).
4. Sélectionner la carte SD cible.
5. Lors de la personnalisation du système :
   * Définir le nom d'hôte (ex. `poste-collecte`), le nom d'utilisateur et son mot de passe.
   * Activer **SSH** et coller la clé publique SSH du PC (`~/.ssh/id_ed25519.pub` ou `~/.ssh/id_rsa.pub`) pour permettre la connexion par clé sans mot de passe.
6. Lancer l'écriture de la carte SD et attendre la fin de la vérification.

## 2. Premier démarrage et connexion SSH par clé

1. Insérer la carte SD dans le Raspberry Pi, brancher le câble Ethernet et alimenter la carte.
2. Vérifier l'adresse IP du Raspberry Pi (`192.168.10.98`).
3. Depuis le PC, se connecter en SSH par clé :

```bash
ssh <utilisateur>@192.168.10.98
