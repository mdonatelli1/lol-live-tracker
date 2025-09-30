@echo off
chcp 65001 >nul
title League of Legends - Live Tracker

:: Couleurs et symboles
echo.
echo ═══════════════════════════════════════════════════════
echo   League of Legends - Live Tracker
echo ═══════════════════════════════════════════════════════
echo.

:: Vérifier si Node.js est installé
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR : Node.js n'est pas installe !
    echo.
    echo Telechargez Node.js sur : https://nodejs.org/
    echo.
    pause
    exit /b 1
)

:: Vérifier si les dépendances sont installées
if not exist "server\node_modules\" (
    echo Installation des dependances...
    cd server
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo Erreur lors de l'installation
        cd ..
        pause
        exit /b 1
    )
    cd ..
    echo Dependances installees !
    echo.
)

:: Démarrer le serveur dans une nouvelle fenêtre
echo Demarrage du serveur proxy...
start "LoL Proxy Server" cmd /k "cd server && node --no-warnings proxy.js"

:: Attendre que le serveur démarre
timeout /t 3 /nobreak >nul

:: Ouvrir l'interface web
echo Ouverture de l'interface...
start "" index.html

echo.
echo ═══════════════════════════════════════════════════════
echo   Application lancee !
echo ═══════════════════════════════════════════════════════
echo.
echo Instructions :
echo   1. Lancez League of Legends
echo   2. Rejoignez une partie
echo   3. L'interface se mettra a jour automatiquement
echo.
echo Pour arreter : Fermez la fenetre "LoL Proxy Server"
echo.
echo ═══════════════════════════════════════════════════════
echo.
pause