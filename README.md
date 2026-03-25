# 🛡️ Floorp Privacy Tool

![GitHub stars](https://img.shields.io/github/stars/chiliz88/floorp-privacy-tool)
![GitHub forks](https://img.shields.io/github/forks/chiliz88/floorp-privacy-tool)
![GitHub issues](https://img.shields.io/github/issues/chiliz88/floorp-privacy-tool)
![GitHub license](https://img.shields.io/github/license/chiliz88/floorp-privacy-tool)
![Platform](https://img.shields.io/badge/platform-Windows-blue)
![Version](https://img.shields.io/badge/version-1.0-green)

Outil d'installation automatisée pour configurer la confidentialité maximale dans le navigateur **Floorp** sur Windows.

## 🚀 Caractéristiques

- ✅ **Installation automatisée** en un clic
- ✅ **150+ paramètres** de confidentialité appliqués
- ✅ **Sauvegarde automatique** du profil existant
- ✅ **Anti-fingerprinting** avancé
- ✅ **Protection contre le suivi** maximale
- ✅ **Sécurité WebRTC** (pas de fuites IP)
- ✅ **Blocage de contenu** dangereux
- ✅ **Télémétrie désactivée** complètement

## 📋 Prérequis

- Windows 10/11
- Floorp installé ([télécharger ici](https://floorp.app/))
- PowerShell 5.1+ (inclus dans Windows)

## 🎯 Installation Rapide

### Méthode 1 : Téléchargement Direct

1. **Téléchargez** le dernier [release](../../releases)
2. **Décompressez** l'archive
3. **Double-cliquez** sur `Lancer-Installation.bat`
4. **Suivez** les instructions

### Méthode 2 : Cloner le dépôt

```bash
git clone https://github.com/username/floorp-privacy-tool.git
cd floorp-privacy-tool
.\Lancer-Installation.bat
```

## 🛡️ Fonctionnalités de Sécurité

### 🔍 Anti-Fingerprinting
- Résistance à l'empreinte numérique
- Letterboxing pour dimensions standardisées
- Protection Canvas API
- Fuseau horaire standardisé

### 🚫 Protection Tracking
- Bloqueur de suivi amélioré
- Cookies tiers bloqués
- En-tête "Do Not Track"
- Référent HTTP contrôlé

### 🔒 Sécurité Réseau
- Protection WebRTC (pas de fuites IP)
- DNS sécurisé
- Prédiction réseau désactivée
- Tests de portail captif désactivés

### 📊 Confidentialité
- Télémétrie complètement désactivée
- Rapports de crash désactivés
- Safe Browsing désactivé
- Géolocalisation désactivée

### 🎮 Contrôle Contenu
- WebGL désactivé
- WebAssembly désactivé
- Autoplay bloqué
- DRM/EME désactivé

## 📁 Structure du Projet

```
floorp-privacy-tool/
├── README.md                          # Ce fichier
├── LICENSE                            # License MIT
├── Install-Confidentialite-Floorp.ps1 # Script PowerShell principal
├── Lancer-Installation.bat            # Lanceur facile
├── floorp-user.js                     # Configuration de confidentialité
├── docs/
│   ├── Guide-Floorp-Confidentialite.md
│   ├── Commandes-about-config-Floorp.md
│   └── README-Pour-Ami.md
└── releases/
    └── Pack-Confidentialite-Floorp.zip
```

## 🔧 Utilisation

### Installation Automatisée
```powershell
# Exécuter le script principal
.\Install-Confidentialite-Floorp.ps1

# Ou utiliser le lanceur facile
.\Lancer-Installation.bat
```

### Vérification
Après installation, dans Floorp :
1. Tapez `about:config`
2. Vérifiez les paramètres :
   - `privacy.resistFingerprinting = true`
   - `privacy.trackingprotection.enabled = true`
   - `webgl.disabled = true`
   - `geo.enabled = false`

### Test de Sécurité
- **Fuites IP** : [browserleaks.com/ip](https://browserleaks.com/ip)
- **Empreinte** : [browserleaks.com/canvas](https://browserleaks.com/canvas)
- **Protections** : `about:protections` dans Floorp

## 🔄 Personnalisation

### Modifier la Configuration
1. Éditez `floorp-user.js`
2. Commentez/décommentez les paramètres souhaités
3. Relancez le script d'installation

### Réinitialiser
Pour revenir à la configuration par défaut :
1. Supprimez `user.js` de votre profil Floorp
2. Redémarrez Floorp

## 🐛 Dépannage

### Problèmes Courants
- **Sites cassés** : Désactivez temporairement `privacy.resistFingerprinting`
- **Script ne s'exécute pas** : Exécutez en tant qu'administrateur
- **Floorp non détecté** : Lancez Floorp au moins une fois avant

### Support
- [Issues GitHub](../../issues)
- [Documentation](docs/)
- [Wiki](../../wiki)

## 🤝 Contribution

Les contributions sont les bienvenues !

1. **Fork** le projet
2. **Créez** une branche (`git checkout -b feature/amazing-feature`)
3. **Commitez** vos changements (`git commit -m 'Add amazing feature'`)
4. **Pushez** (`git push origin feature/amazing-feature`)
5. **Ouvrez** une Pull Request

## 📝 Changelog

### v1.0.0 (2026-03-25)
- 🎉 Version initiale
- ✅ Installation automatisée complète
- ✅ 150+ paramètres de confidentialité
- ✅ Sauvegarde automatique
- ✅ Documentation complète

## 📄 License

Ce projet est sous license [MIT](LICENSE) - voir le fichier LICENSE pour les détails.

## 🙏 Remerciements

- **Floorp Team** - Navigateur excellent basé sur Firefox
- **Arkenfox** - Inspiration pour la configuration user.js
- **Privacy Guides** - Ressources sur la confidentialité

## 🔗 Liens Utiles

- [Site officiel Floorp](https://floorp.app/)
- [Documentation Floorp](https://docs.floorp.app/)
- [Privacy Guides](https://www.privacyguides.org/)
- [Arkenfox user.js](https://github.com/arkenfox/user.js)

## ⭐ Support

Si ce projet vous a aidé, n'hésitez pas à :
- ⭐ Mettre une étoile au dépôt
- 🐛 Signaler les problèmes
- 💡 Suggérer des améliorations
- 📢 Partager le projet

---

**🛡️ Navigation privée et sécurisée pour tous avec Floorp !**
