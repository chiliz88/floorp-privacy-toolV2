# Script d'Installation Facile - Confidentialité Floorp pour Ami

## 📋 Instructions pour votre ami

### 🚀 Installation Automatique (Recommandée)

1. **Télécharger les fichiers** :
   - `Install-Confidentialite-Floorp.ps1` (script principal)
   - `floorp-user.js` (configuration)
   - `Guide-Floorp-Confidentialite.md` (documentation)

2. **Exécuter le script** :
   ```powershell
   # Méthode 1 : Clic droit
   - Clic droit sur "Install-Confidentialite-Floorp.ps1"
   - "Exécuter avec PowerShell"
   
   # Méthode 2 : Ligne de commande
   - Ouvrir PowerShell
   - Naviguer vers le dossier des fichiers
   - Taper : .\Install-Confidentialite-Floorp.ps1
   ```

3. **Suivre les instructions** :
   - Le script détecte automatiquement Floorp
   - Crée une sauvegarde de sécurité
   - Applique tous les paramètres de confidentialité
   - Relance Floorp automatiquement

### 🔧 Installation Manuel (si script échoue)

1. **Fermer complètement Floorp**
2. **Copier manuellement** :
   - Aller dans `%APPDATA%\Floorp\Profiles\*nom-du-profil*\`
   - Copier `floorp-user.js` → `user.js`
   - Relancer Floorp

### ✅ Vérification

Après installation, dans Floorp :
1. Taper `about:config`
2. Vérifier ces paramètres :
   - `privacy.resistFingerprinting` = `true`
   - `privacy.trackingprotection.enabled` = `true`
   - `webgl.disabled` = `true`
   - `geo.enabled` = `false`

3. Tester sur :
   - `browserleaks.com/ip` (fuites IP)
   - `browserleaks.com/canvas` (empreinte)

### 🛡️ Ce que fait le script

- ✅ **Anti-fingerprinting** : Protège contre l'identification
- ✅ **Anti-tracking** : Bloque les traceurs
- ✅ **Sécurité WebRTC** : Empêche les fuites d'IP
- ✅ **Blocage contenu** : Désactive WebGL/WebAssembly
- ✅ **Confidentialité** : Désactive la télémétrie
- ✅ **Sécurité réseau** : Configure DNS/référent
- ✅ **150+ paramètres** de sécurité appliqués

### ⚠️ Points importants

- **Sauvegarde automatique** : Le script crée une sauvegarde sur le bureau
- **Compatibilité** : Fonctionne sur Windows 10/11
- **Réversible** : Supprimez simplement `user.js` pour revenir en arrière
- **Sites cassés** : Si des sites ne fonctionnent pas, désactivez temporairement `privacy.resistFingerprinting`

### 🆘 Support

Si problème :
1. Vérifier que Floorp est bien installé et lancé au moins une fois
2. Exécuter le script en tant qu'administrateur
3. Consulter le guide `Guide-Floorp-Confidentialite.md`

---

## 📦 Contenu du Pack

1. **Install-Confidentialite-Floorp.ps1** - Script d'installation automatisé
2. **floorp-user.js** - Configuration de confidentialité complète
3. **Guide-Floorp-Confidentialite.md** - Documentation détaillée
4. **Commandes-about-config-Floorp.md** - Référence rapide

## 🎯 Résultat Final

Votre ami aura un Floorp configuré pour :
- Confidentialité maximale
- Protection contre le suivi
- Sécurité renforcée
- Navigation privée

**Le script fait tout automatiquement en quelques clics !** 🚀
