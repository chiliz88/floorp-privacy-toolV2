# Script d'Installation Automatisée de Confidentialité pour Floorp
# Auteur : Cascade Assistant
# Version : 1.0
# Compatible : Windows PowerShell 5.1+

# ============================================
# CONFIGURATION
# ============================================

# Couleurs pour l'affichage
$Colors = @{
    Success = "Green"
    Warning = "Yellow"
    Error = "Red"
    Info = "Cyan"
    Title = "Magenta"
}

# ============================================
# FONCTIONS UTILITAIRES
# ============================================

function Write-ColorOutput {
    param([string]$Message, [string]$Color = "White")
    Write-Host $Message -ForegroundColor $Colors[$Color]
}

function Test-AdminPrivileges {
    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Get-FloorpProfilePath {
    $floorpPath = "$env:APPDATA\Floorp\Profiles"
    if (Test-Path $floorpPath) {
        $profiles = Get-ChildItem $floorpPath -Directory
        if ($profiles.Count -eq 0) {
            return $null
        }
        # Priorité au profil default-release
        $defaultProfile = $profiles | Where-Object { $_.Name -like "*default-release*" }
        if ($defaultProfile) {
            return $defaultProfile.FullName
        }
        # Sinon prendre le premier profil
        return $profiles[0].FullName
    }
    return $null
}

function Stop-FloorpProcesses {
    Write-ColorOutput "🔍 Recherche des processus Floorp..." "Info"
    $floorpProcesses = Get-Process floorp -ErrorAction SilentlyContinue
    
    if ($floorpProcesses) {
        Write-ColorOutput "⏹️  Arrêt des processus Floorp..." "Warning"
        $floorpProcesses | Stop-Process -Force
        Start-Sleep -Seconds 2
        Write-ColorOutput "✅ Tous les processus Floorp ont été arrêtés" "Success"
    } else {
        Write-ColorOutput "ℹ️  Aucun processus Floorp trouvé" "Info"
    }
}

function Backup-CurrentProfile {
    param([string]$ProfilePath)
    
    $backupPath = "$env:USERPROFILE\Desktop\Floorp-Backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    
    try {
        Write-ColorOutput "💾 Sauvegarde du profil actuel..." "Info"
        Copy-Item $ProfilePath $backupPath -Recurse -Force
        Write-ColorOutput "✅ Sauvegarde créée : $backupPath" "Success"
        return $backupPath
    } catch {
        Write-ColorOutput "❌ Erreur lors de la sauvegarde : $($_.Exception.Message)" "Error"
        return $null
    }
}

function Install-PrivacyConfig {
    param([string]$ProfilePath)
    
    $userJsPath = Join-Path $ProfilePath "user.js"
    $tempUserJs = "$env:TEMP\floorp-user.js"
    
    try {
        Write-ColorOutput "📝 Création du fichier user.js..." "Info"
        
        # Contenu du fichier user.js
        $userJsContent = @"
//
// Fichier user.js durci pour Floorp - Configuration de Confidentialité Maximale
// Généré automatiquement le $(Get-Date -Format 'dd/MM/yyyy HH:mm:ss')
//
// Installation : Copié automatiquement dans votre profil Floorp
// Support : https://floorp.app/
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
"@
        
        # Écrire le fichier user.js
        $userJsContent | Out-File -FilePath $tempUserJs -Encoding UTF8 -Force
        Copy-Item $tempUserJs $userJsPath -Force
        
        Write-ColorOutput "✅ Fichier user.js installé avec succès" "Success"
        return $true
    } catch {
        Write-ColorOutput "❌ Erreur lors de l'installation : $($_.Exception.Message)" "Error"
        return $false
    } finally {
        if (Test-Path $tempUserJs) {
            Remove-Item $tempUserJs -Force
        }
    }
}

function Start-Floorp {
    try {
        Write-ColorOutput "🚀 Lancement de Floorp..." "Info"
        Start-Process floorp
        Write-ColorOutput "✅ Floorp lancé avec succès" "Success"
    } catch {
        Write-ColorOutput "⚠️  Impossible de lancer Floorp automatiquement. Lancez-le manuellement." "Warning"
    }
}

function Show-VerificationSteps {
    Write-ColorOutput "`n🔍 ÉTAPES DE VÉRIFICATION RECOMMANDÉES :" "Title"
    Write-ColorOutput "1. Dans Floorp, tapez 'about:config' dans la barre d'adresse" "Info"
    Write-ColorOutput "2. Vérifiez ces paramètres clés :" "Info"
    Write-ColorOutput "   - privacy.resistFingerprinting = true" "Info"
    Write-ColorOutput "   - privacy.trackingprotection.enabled = true" "Info"
    Write-ColorOutput "   - webgl.disabled = true" "Info"
    Write-ColorOutput "   - geo.enabled = false" "Info"
    Write-ColorOutput "3. Testez sur ces sites :" "Info"
    Write-ColorOutput "   - browserleaks.com/ip (test fuites IP)" "Info"
    Write-ColorOutput "   - browserleaks.com/canvas (test empreinte)" "Info"
    Write-ColorOutput "4. Vérifiez les protections : about:protections" "Info"
}

function Show-Troubleshooting {
    Write-ColorOutput "`n🛠️  DÉPANNAGE :" "Title"
    Write-ColorOutput "• Si des sites sont cassés : désactivez temporairement privacy.resistFingerprinting" "Warning"
    Write-ColorOutput "• Pour réinitialiser un paramètre : clic droit → Réinitialiser dans about:config" "Warning"
    Write-ColorOutput "• Sauvegardez régulièrement votre profil Floorp" "Warning"
    Write-ColorOutput "• Consultez le guide complet fourni avec le script" "Warning"
}

# ============================================
# PROGRAMME PRINCIPAL
# ============================================

function Main {
    Clear-Host
    
    Write-ColorOutput "╔══════════════════════════════════════════════════════════════╗" "Title"
    Write-ColorOutput "║     INSTALLATION AUTOMATISÉE DE CONFIDENTIALITÉ FLOORP      ║" "Title"
    Write-ColorOutput "║                    Version 1.0                              ║" "Title"
    Write-ColorOutput "╚══════════════════════════════════════════════════════════════╝" "Title"
    
    Write-ColorOutput "`n🔍 DÉTECTION DE L'ENVIRONNEMENT..." "Info"
    
    # Vérifier si Floorp est installé
    $floorpPath = Get-FloorpProfilePath
    if (-not $floorpPath) {
        Write-ColorOutput "❌ Floorp n'est pas installé ou aucun profil trouvé!" "Error"
        Write-ColorOutput "Veuillez installer Floorp depuis https://floorp.app/" "Warning"
        Write-ColorOutput "Puis lancez Floorp au moins une fois pour créer un profil." "Warning"
        return
    }
    
    Write-ColorOutput "✅ Floorp détecté : $floorpPath" "Success"
    
    # Vérifier les privilèges admin
    if (-not (Test-AdminPrivileges)) {
        Write-ColorOutput "⚠️  Script non exécuté en tant qu'administrateur" "Warning"
        Write-ColorOutput "Certains paramètres pourraient ne pas s'appliquer correctement" "Warning"
    }
    
    Write-ColorOutput "`n🚨 ATTENTION : Ce script va modifier votre configuration Floorp!" "Warning"
    Write-ColorOutput "Une sauvegarde sera automatiquement créée." "Warning"
    
    $continue = Read-Host "`nVoulez-vous continuer? (O/N)"
    if ($continue -notmatch "^[Oo]$") {
        Write-ColorOutput "❌ Installation annulée par l'utilisateur" "Error"
        return
    }
    
    # Étape 1 : Arrêter Floorp
    Stop-FloorpProcesses
    
    # Étape 2 : Sauvegarder
    $backupPath = Backup-CurrentProfile -ProfilePath $floorpPath
    
    # Étape 3 : Installer la configuration
    $installSuccess = Install-PrivacyConfig -ProfilePath $floorpPath
    
    if ($installSuccess) {
        Write-ColorOutput "`n🎉 INSTALLATION TERMINÉE AVEC SUCCÈS!" "Success"
        
        if ($backupPath) {
            Write-ColorOutput "💾 Sauvegarde disponible : $backupPath" "Success"
        }
        
        # Étape 4 : Lancer Floorp
        Start-Floorp
        
        # Afficher les étapes de vérification
        Show-VerificationSteps
        Show-Troubleshooting
        
        Write-ColorOutput "`n📚 DOCUMENTATION COMPLÈTE disponible dans les fichiers :" "Info"
        Write-ColorOutput "• Guide-Floorp-Confidentialite.md" "Info"
        Write-ColorOutput "• Commandes-about-config-Floorp.md" "Info"
        
    } else {
        Write-ColorOutput "`n❌ ÉCHEC DE L'INSTALLATION" "Error"
        if ($backupPath) {
            Write-ColorOutput "💾 Votre profil original a été sauvegardé : $backupPath" "Warning"
        }
    }
    
    Write-ColorOutput "`nAppuyez sur Entrée pour quitter..." "Info"
    Read-Host
}

# Lancer le programme principal
Main
