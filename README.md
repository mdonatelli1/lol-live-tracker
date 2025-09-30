# 🎮 League of Legends - Live Tracker

Application web en temps réel pour suivre vos statistiques et événements pendant vos parties de League of Legends.

## ✨ Fonctionnalités

-   **Stats du joueur actif** : PV, Mana, AD, AP, Or, Niveau en temps réel
-   **Journal d'événements** : Kills, Dragons, Baron, Tours détruites
-   **Liste des joueurs** : Équipes Bleue et Rouge avec KDA

## 🚀 Installation

### Prérequis

-   [Node.js](https://nodejs.org/) (version 16 ou supérieure)
-   League of Legends installé
-   Un navigateur moderne (Chrome, Firefox, Edge)

### Étapes

1. **Téléchargez le projet**

    ```bash
    git clone https://github.com/mdonatelli1/lol-live-tracker.git
    cd lol-live-tracker
    ```

2. **Lancez l'application**

    Double-cliquez sur `start.bat`

    Le script va automatiquement :

    - Vérifier que Node.js est installé
    - Installer les dépendances si nécessaire
    - Démarrer le serveur proxy
    - Ouvrir l'interface dans votre navigateur

3. **Lancez une partie** dans League of Legends

4. **Les stats s'affichent automatiquement** !

## 📁 Structure du Projet

```
League of Legends - Live Tracker/
│
├── .gitignore
├── start.bat          # 🚀 Double-cliquez ici pour lancer
├── README.md
├── index.html         # Interface web
│
└── server/
    ├── package.json
    └── proxy.js       # Serveur proxy pour l'API LoL
```

## 🎯 Utilisation

### Lancer l'application

Double-cliquez sur `start.bat`

### Arrêter l'application

Fermez la fenêtre **"LoL Proxy Server"**

## ⚠️ Dépannage

### "Aucune partie en cours"

-   Vérifiez qu'une partie LoL est lancée
-   Assurez-vous que le serveur proxy tourne (fenêtre "LoL Proxy Server")
-   Redémarrez le client LoL si nécessaire

### Node.js n'est pas installé

Téléchargez et installez Node.js depuis https://nodejs.org/

### Erreur lors de l'installation

```bash
cd server
rmdir /s /q node_modules
del package-lock.json
npm install
```

## 🛠️ Technologies

-   **Frontend** : HTML5, JavaScript (Vanilla), Tailwind CSS
-   **Backend** : Node.js, Express.js
-   **API** : League of Legends Live Client Data API

## 📝 Note

Ce projet utilise l'API locale du client League of Legends accessible pendant une partie. Il n'est pas officiellement affilié à Riot Games.

---

**Créé par [mdonatelli1](https://github.com/mdonatelli1)**
