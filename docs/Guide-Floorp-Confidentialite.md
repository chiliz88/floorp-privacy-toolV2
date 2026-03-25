# Guide d'Installation et Configuration de Confidentialité pour Floorp

## 📋 Table des Matières

1. [Installation de Floorp](#installation-de-floorp)
2. [Configuration du Profil](#configuration-du-profil)
3. [Installation du user.js Durci](#installation-du-userjs-durci)
4. [Vérification des Paramètres](#vérification-des-paramètres)
5. [Extensions Recommandées](#extensions-recommandées)
6. [Dépannage](#dépannage)

---

## 🚀 Installation de Floorp

### Windows
1. Téléchargez Floorp depuis [floorp.app](https://floorp.app/)
2. Exécutez l'installateur
3. Lancez Floorp une première fois pour créer le profil

### Linux
```bash
# Arch Linux
sudo pacman -S floorp

# Ubuntu/Debian
sudo add-repertoire ppa:floorp-app/floorp
sudo apt update
sudo apt install floorp
```

### macOS
1. Téléchargez le fichier `.dmg` depuis floorp.app
2. Glissez Floorp dans Applications
3. Lancez depuis Launchpad ou le dossier Applications

---

## 📁 Configuration du Profil

### Localisation des Profils

#### Windows
```
%APPDATA%\Floorp\Profiles\
```

#### Linux
```
~/.floorp/profile.default-release/
```

#### macOS
```
~/Library/Application Support/Floorp/Profiles/
```

### Identifier votre Profil
1. Tapez `about:profiles` dans la barre d'adresse
2. Repérez le profil par défaut (généralement `default-release`)
3. Notez le chemin du répertoire racine

---

## 🔒 Installation du user.js Durci

### Méthode 1 : Copie Manuel (Recommandée)

1. **Fermez complètement Floorp**
2. **Téléchargez** le fichier `floorp-user.js`
3. **Copiez** le fichier dans votre répertoire de profil
4. **Renommez** le fichier en `user.js`
5. **Redémarrez** Floorp

### Méthode 2 : Ligne de Commande

#### Windows (PowerShell)
```powershell
# Arrêter Floorp
Stop-Process -Name floorp -Force

# Copier le fichier
Copy-Item "C:\Users\Admin\CascadeProjects\floorp-user.js" "$env:APPDATA\Floorp\Profiles\*\user.js" -Force

# Relancer Floorp
Start-Process floorp
```

#### Linux (Bash)
```bash
# Arrêter Floorp
pkill floorp

# Copier le fichier
cp ~/floorp-user.js ~/.floorp/profile.default-release/user.js

# Relancer Floorp
floorp &
```

---

## ✅ Vérification des Paramètres

### Pages de Vérification Importantes

#### 1. about:config
Tapez `about:config` et vérifiez ces paramètres clés :
- `privacy.resistFingerprinting` = `true`
- `privacy.trackingprotection.enabled` = `true`
- `toolkit.telemetry.enabled` = `false`
- `webgl.disabled` = `true`

#### 2. about:support
Vérifiez que :
- "Protections contre le suivi" sont actives
- "Mode de navigation privé" est configuré
- Les extensions système sont désactivées

#### 3. Test de Fuite WebRTC
Visitez [browserleaks.com/ip](https://browserleaks.com/ip) pour vérifier :
- Aucune adresse IP locale n'est exposée
- L'adresse IP publique est correcte

---

## 🧩 Extensions Recommandées

### Extensions Essentielles
1. **uBlock Origin** - Bloqueur de publicités
2. **NoScript** - Contrôle JavaScript
3. **HTTPS Everywhere** - Force HTTPS
4. **Decentraleyes** - Empêche le suivi via CDN

### Extensions de Confidentialité Additionnelles
1. **Privacy Badger** - Protection contre le suivi
2. **Cookie AutoDelete** - Gestion automatique des cookies
3. **Multi-Account Containers** - Isolation des sites

### Installation
1. Visitez les pages AMO (addons.mozilla.org)
2. Cliquez sur "Ajouter à Floorp"
3. Autorisez l'installation

---

## 🔧 Configuration Additionnelle

### Politiques d'Entreprise (Optionnel)

Créez un fichier `policies.json` dans le répertoire d'installation de Floorp :

```json
{
  "policies": {
    "DisableAppUpdate": false,
    "DisableTelemetry": true,
    "DisablePocket": true,
    "DisableFirefoxStudies": true,
    "Cookies": {
      "Allow": ["https://example.com"],
      "Block": ["https://tracker.com"],
      "Default": true
    }
  }
}
```

### DNS sur HTTPS (Si souhaité)
Pour activer DoH avec un fournisseur de confiance :
```javascript
// about:config
network.trr.mode = 2
network.trr.uri = "https://dns.nextdns.io/XXXXX"
```

---

## ⚠️ Dépannage

### Problèmes Courants

#### Sites Web Cassés
**Cause** : `privacy.resistFingerprinting = true`
**Solution** :
1. Tapez `about:config`
2. Recherchez `privacy.resistFingerprinting`
3. Mettez `false` temporairement
4. Rechargez la page

#### Extensions Non Fonctionnelles
**Cause** : JavaScript désactivé
**Solution** :
1. Utilisez NoScript pour autoriser sélectivement
2. Ou désactivez `javascript.options.wasm = false`

#### Connexions Lentes
**Cause** : Trop de protections actives
**Solution** :
1. Désactivez `network.dns.disablePrefetch = false`
2. Ou utilisez `network.trr.mode = 2`

### Réinitialisation
Pour réinitialiser un paramètre :
1. `about:config`
2. Recherchez le paramètre
3. Clic droit → "Réinitialiser"

### Sauvegarde du Profil
```bash
# Linux
cp -r ~/.floorp/ ~/floorp-backup/

# Windows
Copy-Item "$env:APPDATA\Floorp" "$env:USERPROFILE\floorp-backup" -Recurse
```

---

## 📊 Niveaux de Sécurité

### 🟢 Basique (Recommandé pour débutants)
- Protection contre le tracking standard
- Bloqueur de publicités
- HTTPS Everywhere

### 🟡 Intermédiaire (Configuration actuelle)
- Anti-fingerprinting activé
- Télémétrie désactivée
- WebRTC protégé

### 🔴 Avancé (Pour experts)
- Tous les paramètres activés
- JavaScript sélectif
- DNS personnalisé

---

## 🔄 Maintenance

### Mises à Jour
1. Désactivez les mises à jour automatiques si souhaité
2. Vérifiez manuellement chaque mois
3. Sauvegardez votre profil avant les mises à jour

### Nettoyage Régulier
1. Videz le cache : `Ctrl+Shift+Del`
2. Supprimez les cookies non essentiels
3. Vérifiez les permissions des sites

---

## 📚 Ressources Additionnelles

- [Site officiel Floorp](https://floorp.app/)
- [Documentation Floorp](https://docs.floorp.app/)
- [Arkenfox user.js](https://github.com/arkenfox/user.js)
- [Privacy Guides](https://www.privacyguides.org/)

---

## 🎯 Résumé Rapide

1. **Installez** Floorp
2. **Copiez** `user.js` dans votre profil
3. **Installez** uBlock Origin et NoScript
4. **Vérifiez** avec `about:config`
5. **Testez** sur browserleaks.com

Votre Floorp est maintenant configuré pour une confidentialité maximale ! 🛡️
