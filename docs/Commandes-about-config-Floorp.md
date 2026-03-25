# Commandes about:config Essentielles pour Floorp

## 🚨 ATTENTION
Avant de modifier ces paramètres :
1. Sauvegardez votre profil Floorp
2. Fermez et relancez Floorp après modifications
3. Testez sur des sites non critiques d'abord

---

## 🔍 ACCÈS À about:config

1. Tapez `about:config` dans la barre d'adresse
2. Cliquez sur "Accepter le risque et continuer"
3. Utilisez la barre de recherche pour trouver chaque paramètre

---

## 🛡️ CONFIDENTIALITÉ ET SUIVI

### Protection contre le suivi
```
privacy.trackingprotection.enabled = true
privacy.trackingprotection.pbmode.enabled = true
privacy.trackingprotection.socialtracking.enabled = true
```

### Anti-fingerprinting
```
privacy.resistFingerprinting = true
privacy.resistFingerprinting.autoDeclineNoUserInputCanvasPrompts = true
privacy.resistFingerprinting.letterboxing = true
```

### Cookies et stockage
```
network.cookie.cookieBehavior = 5
network.cookie.thirdparty.sessionOnly = true
network.cookie.thirdparty.nonsecureSessionOnly = true
```

### En-tête Ne pas suivre
```
privacy.donottrackheader.enabled = true
```

---

## 🌐 SÉCURITÉ RÉSEAU

### WebRTC (prévenir les fuites IP)
```
media.peerconnection.ice.default_address_only = true
media.peerconnection.ice.no_host = true
media.peerconnection.use_document_iceservers = false
media.peerconnection.identity.enabled = false
```

### Référent HTTP
```
network.http.sendRefererHeader = 1
network.http.referer.spoofSource = true
network.http.referer.trimmingPolicy = 2
```

### DNS et résolution
```
network.trr.mode = 5
network.trr.uri = ""
network.dns.disablePrefetch = true
network.dns.disablePrefetchFromHTTPS = true
```

---

## 📊 TÉLÉMÉTRIE ET COLLECTE DE DONNÉES

### Télémétrie principale
```
toolkit.telemetry.enabled = false
toolkit.telemetry.unified = false
toolkit.telemetry.archive.enabled = false
toolkit.telemetry.newProfilePing.enabled = false
toolkit.telemetry.shutdownPingSender.enabled = false
toolkit.telemetry.updatePing.enabled = false
toolkit.telemetry.bhrPing.enabled = false
toolkit.telemetry.firstShutdownPing.enabled = false
```

### Experiments et Normandy
```
app.normandy.enabled = false
app.normandy.api_url = ""
app.shield.optoutstudies.enabled = false
```

### Rapports de crash
```
breakpad.reportURL = ""
browser.tabs.crashReporting.sendReport = false
browser.crashReports.unsubmittedCheck.enabled = false
```

---

## 🎮 SÉCURITÉ CONTENU

### WebGL et WebAssembly
```
webgl.disabled = true
webgl.enable-webgl2 = false
javascript.options.wasm = false
javascript.options.wasm_baselinejit = false
javascript.options.wasm_ionjit = false
```

### Safe Browsing (Google)
```
browser.safebrowsing.malware.enabled = false
browser.safebrowsing.phishing.enabled = false
browser.safebrowsing.downloads.enabled = false
browser.safebrowsing.downloads.remote.enabled = false
```

### Géolocalisation et capteurs
```
geo.enabled = false
geo.provider.ms-windows-location = false
geo.provider.use_corelocation = false
geo.provider.network.url = ""
device.sensors.enabled = false
device.sensors.motion.enabled = false
device.sensors.orientation.enabled = false
device.sensors.proximity.enabled = false
```

---

## 🎨 INTERFACE ET INTÉGRATIONS

### Pocket (désactiver)
```
extensions.pocket.enabled = false
extensions.pocket.api = ""
extensions.pocket.site = ""
```

### Nouvel onglet et contenu sponsorisé
```
browser.newtabpage.activity-stream.feeds.system.topstories = false
browser.newtabpage.activity-stream.feeds.snippets = false
browser.newtabpage.activity-stream.showSponsored = false
browser.newtabpage.activity-stream.showSponsoredTopSites = false
```

### Extensions système
```
extensions.screenshots.disabled = true
extensions.webcompat-reporter.disabled = true
```

---

## 🎬 MÉDIAS ET AUTOPARTAGE

### Autoplay
```
media.autoplay.default = 5
media.autoplay.block-event.enabled = true
media.autoplay.block-webaudio = true
```

### DRM/EME
```
media.eme.enabled = false
media.gmp-widevinecdm.enabled = false
```

---

## 🔧 CONNEXIONS AUTOMATIQUES

### Tests de portail captif
```
network.captive-portal-service.enabled = false
```

### Prédiction réseau
```
network.predictor.enabled = false
network.predictor.enable-prefetch = false
```

---

## 🔒 SÉCURITÉ AVANCÉE

### Encrypted Client Hello (ECH)
```
network.dns.echconfig.enabled = true
network.dns.http3_echconfig.enabled = true
```

### Sécurité SSL/TLS
```
security.fileuri.strict_origin_policy = true
security.OCSP.enabled = 1
security.OCSP.require = true
```

---

## 💾 PERFORMANCE ET MÉMOIRE

### Cache
```
browser.cache.disk.enable = false
browser.cache.memory.enable = true
browser.cache.memory.capacity = 1024000
```

### Performance monitoring
```
dom.enable_performance = false
dom.enable_user_timing = false
```

---

## 🧹 NETTOYAGE MÉTADONNÉES

### Identifiants de suivi
```
app.normandy.user_id = ""
toolkit.telemetry.cachedClientID = ""
security.sandbox.content.tempDirSuffix = ""
```

---

## 🔄 NAVIGATION PRIVÉE

### Mode privé par défaut
```
browser.privatebrowsing.autostart = true
```

---

## ⚡ COMMANDES RAPIDES

### Copier-coller ces commandes dans about:config :

#### Pour activer la protection maximale :
```
privacy.resistFingerprinting=true;privacy.trackingprotection.enabled=true;webgl.disabled=true;javascript.options.wasm=false
```

#### Pour désactiver la télémétrie :
```
toolkit.telemetry.enabled=false;app.normandy.enabled=false;browser.safebrowsing.malware.enabled=false
```

#### Pour sécuriser WebRTC :
```
media.peerconnection.ice.default_address_only=true;media.peerconnection.ice.no_host=true;media.peerconnection.enabled=false
```

---

## ⚠️ PARAMÈTRES POTENTIELLEMENT PROBLÉMATIQUES

Ces paramètres peuvent casser certains sites :

### 1. privacy.resistFingerprinting = true
**Problème** : Fuseau horaire UTC, sites cassés
**Solution** : Mettre `false` temporairement

### 2. webgl.disabled = true
**Problème** : Jeux 3D, applications graphiques
**Solution** : Activer pour sites spécifiques

### 3. javascript.options.wasm = false
**Problème** : Applications web modernes
**Solution** : Utiliser NoScript pour autoriser sélectivement

---

## 🔍 VÉRIFICATION

### Sites de test recommandés :
1. **Fuites IP** : browserleaks.com/ip
2. **Empreinte numérique** : browserleaks.com/canvas
3. **WebRTC** : browserleaks.com/webrtc
4. **Headers** : webbrowsertools.com/http-header-test

### Pages internes Floorp :
- `about:config` - Configuration
- `about:support` - Informations système
- `about:privacy` - Rapport de confidentialité
- `about:protections` - Protections activées

---

## 📝 NOTES PERSONNALISÉES

Utilisez cette section pour noter vos modifications personnalisées :

```
// Mes modifications personnalisées :
// Date : __/__/____
// Raison : 
//
// Exemple :
// network.trr.mode = 2  // Activé DoH avec Cloudflare
// geo.enabled = true    // Pour maps.google.com
```

---

## 🚀 Sauvegarde et Restauration

### Exporter vos paramètres :
1. `about:config` → clic droit → "Exporter les préférences"
2. Sauvegardez le fichier `.json`

### Importer des paramètres :
1. `about:config` → clic droit → "Importer les préférences"
2. Sélectionnez votre fichier `.json`

---

## 📞 SUPPORT

Si vous rencontrez des problèmes :
1. Vérifiez la console : `about:debugging`
2. Testez en mode sans échec : `floorp --safe-mode`
3. Réinitialisez les paramètres problématiques

---

**🎯 Conseil final** : Appliquez les paramètres progressivement et testez après chaque modification pour identifier rapidement les causes de problèmes.
