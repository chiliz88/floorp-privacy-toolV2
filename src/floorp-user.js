//
// Fichier user.js durci pour Floorp
// Basé sur les meilleures pratiques de confidentialité Firefox
//
// Installation : Copier ce fichier dans le répertoire du profil Floorp
// Linux : ~/.floorp/profile.default-release/
// Windows : %APPDATA%\Floorp\Profiles\profile.default-release\
//

// ============================================================================
// === PROTECTION CONTRE LE SUIVI ===
// ============================================================================

// Activer la protection améliorée contre le suivi
user_pref("privacy.trackingprotection.enabled", true);
user_pref("privacy.trackingprotection.pbmode.enabled", true);
user_pref("privacy.trackingprotection.socialtracking.enabled", true);

// Bloquer les cookies tiers
user_pref("network.cookie.cookieBehavior", 5);
user_pref("network.cookie.thirdparty.sessionOnly", true);
user_pref("network.cookie.thirdparty.nonsecureSessionOnly", true);

// ============================================================================
// === ANTI-EMPREINTES NUMÉRIQUES ===
// ============================================================================

// Résister à l'empreinte numérique (expérimental)
user_pref("privacy.resistFingerprinting", true);
user_pref("privacy.resistFingerprinting.autoDeclineNoUserInputCanvasPrompts", true);

// Désactiver l'API Canvas pour l'empreinte numérique
user_pref("privacy.resistFingerprinting.letterboxing", true);
user_pref("privacy.resistFingerprinting.letterboxing.dimensions", "800,600,400,300");

// ============================================================================
// === WEBRTC ET SÉCURITÉ RÉSEAU ===
// ============================================================================

// Empêcher les fuites d'IP via WebRTC
user_pref("media.peerconnection.ice.default_address_only", true);
user_pref("media.peerconnection.ice.no_host", true);
user_pref("media.peerconnection.use_document_iceservers", false);
user_pref("media.peerconnection.identity.enabled", false);

// Référent HTTP
user_pref("network.http.sendRefererHeader", 1);
user_pref("network.http.referer.spoofSource", true);
user_pref("network.http.referer.trimmingPolicy", 2);

// ============================================================================
// === TÉLÉMÉTRIE ET COLLECTE DE DONNÉES ===
// ============================================================================

// Désactiver toutes les formes de télémétrie
user_pref("toolkit.telemetry.enabled", false);
user_pref("toolkit.telemetry.unified", false);
user_pref("toolkit.telemetry.archive.enabled", false);
user_pref("toolkit.telemetry.newProfilePing.enabled", false);
user_pref("toolkit.telemetry.shutdownPingSender.enabled", false);
user_pref("toolkit.telemetry.updatePing.enabled", false);
user_pref("toolkit.telemetry.bhrPing.enabled", false);
user_pref("toolkit.telemetry.firstShutdownPing.enabled", false);

// Experiments et normandy
user_pref("app.normandy.enabled", false);
user_pref("app.normandy.api_url", "");
user_pref("app.shield.optoutstudies.enabled", false);

// ============================================================================
// === SÉCURITÉ ET CONTENU ===
// ============================================================================

// Désactiver WebGL (risque de sécurité)
user_pref("webgl.disabled", true);
user_pref("webgl.enable-webgl2", false);

// Désactiver WebAssembly
user_pref("javascript.options.wasm", false);
user_pref("javascript.options.wasm_baselinejit", false);
user_pref("javascript.options.wasm_ionjit", false);

// Safe Browsing (envoie des données à Google)
user_pref("browser.safebrowsing.malware.enabled", false);
user_pref("browser.safebrowsing.phishing.enabled", false);
user_pref("browser.safebrowsing.downloads.enabled", false);
user_pref("browser.safebrowsing.downloads.remote.enabled", false);

// ============================================================================
// === DNS ET RÉSOLUTION ===
// ============================================================================

// Désactiver DNS sur HTTPS (TRR) - utiliser DNS système
user_pref("network.trr.mode", 5);
user_pref("network.trr.uri", "");

// Désactiver la prédiction DNS
user_pref("network.dns.disablePrefetch", true);
user_pref("network.dns.disablePrefetchFromHTTPS", true);

// ============================================================================
// === GÉOLOCALISATION ET CAPTEURS ===
// ============================================================================

// Désactiver la géolocalisation
user_pref("geo.enabled", false);
user_pref("geo.provider.ms-windows-location", false);
user_pref("geo.provider.use_corelocation", false);
user_pref("geo.provider.network.url", "");

// Désactiver les capteurs
user_pref("device.sensors.enabled", false);
user_pref("device.sensors.motion.enabled", false);
user_pref("device.sensors.orientation.enabled", false);
user_pref("device.sensors.proximity.enabled", false);

// ============================================================================
// === MÉDIAS ET AUTOPARTAGE ===
// ============================================================================

// Désactiver l'autoplay
user_pref("media.autoplay.default", 5);
user_pref("media.autoplay.block-event.enabled", true);
user_pref("media.autoplay.block-webaudio", true);

// Désactiver DRM/EME
user_pref("media.eme.enabled", false);
user_pref("media.gmp-widevinecdm.enabled", false);

// ============================================================================
// === POCKET ET INTÉGRATIONS ===
// ============================================================================

// Désactiver Pocket
user_pref("extensions.pocket.enabled", false);
user_pref("extensions.pocket.api", "");
user_pref("extensions.pocket.site", "");

// Désactiver les suggestions et contenus sponsorisés
user_pref("browser.newtabpage.activity-stream.feeds.system.topstories", false);
user_pref("browser.newtabpage.activity-stream.feeds.snippets", false);
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);

// ============================================================================
// === MISES À JOUR ET CONNEXIONS AUTOMATIQUES ===
// ============================================================================

// Désactiver les tests de portail captif
user_pref("network.captive-portal-service.enabled", false);

// Désactiver les connexions automatiques
user_pref("network.predictor.enabled", false);
user_pref("network.predictor.enable-prefetch", false);

// ============================================================================
// === INTERFACE ET EXPÉRIENCE UTILISATEUR ===
// ============================================================================

// Activer l'en-tête "Ne pas suivre"
user_pref("privacy.donottrackheader.enabled", true);

// Mode de navigation privé par défaut
user_pref("browser.privatebrowsing.autostart", true);

// Désactiver la collecte de données santé
user_pref("browser.newtabpage.activity-stream.feeds.telemetry", false);
user_pref("browser.newtabpage.activity-stream.telemetry", false);

// ============================================================================
// === SÉCURITÉ ADDITIONNELLE ===
// ============================================================================

// Activer Encrypted Client Hello (ECH)
user_pref("network.dns.echconfig.enabled", true);
user_pref("network.dns.http3_echconfig.enabled", true);

// Désactiver les extensions système non désirées
user_pref("extensions.screenshots.disabled", true);
user_pref("extensions.webcompat-reporter.disabled", true);

// Sécurité réseau
user_pref("security.fileuri.strict_origin_policy", true);
user_pref("security.OCSP.enabled", 1);
user_pref("security.OCSP.require", true);

// ============================================================================
// === PERFORMANCE ET MÉMOIRE ===
// ============================================================================

// Optimisations mémoire
user_pref("browser.cache.disk.enable", false);
user_pref("browser.cache.memory.enable", true);
user_pref("browser.cache.memory.capacity", 1024000);

// Désactiver la collecte de données de performance
user_pref("dom.enable_performance", false);
user_pref("dom.enable_user_timing", false);

// ============================================================================
// === NETTOYAGE MÉTADONNÉES ===
// ============================================================================

// Réinitialiser les identifiants de suivi
user_pref("app.normandy.user_id", "");
user_pref("toolkit.telemetry.cachedClientID", "");
user_pref("security.sandbox.content.tempDirSuffix", "");

// Désactiver les rapports de crash
user_pref("breakpad.reportURL", "");
user_pref("browser.tabs.crashReporting.sendReport", false);
user_pref("browser.crashReports.unsubmittedCheck.enabled", false);

console.log("Configuration user.js durcie pour Floorp chargée avec succès!");
