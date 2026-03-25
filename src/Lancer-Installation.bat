@echo off
:: Script Batch pour lancer le script PowerShell
:: Installation Facile - Confidentialité Floorp

echo.
echo ========================================
echo    Installation Confidentialite Floorp
echo ========================================
echo.

:: Vérifier si PowerShell est disponible
where powershell >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Erreur: PowerShell n'est pas disponible sur ce systeme.
    pause
    exit /b 1
)

:: Vérifier si le script PowerShell existe
if not exist "Install-Confidentialite-Floorp.ps1" (
    echo Erreur: Le fichier Install-Confidentialite-Floorp.ps1 n'a pas ete trouve.
    echo Assurez-vous que ce fichier est dans le meme dossier que ce script.
    pause
    exit /b 1
)

echo Lancement du script d'installation...
echo.

:: Lancer le script PowerShell
powershell -ExecutionPolicy Bypass -File "Install-Confidentialite-Floorp.ps1"

echo.
echo Installation terminee!
pause
