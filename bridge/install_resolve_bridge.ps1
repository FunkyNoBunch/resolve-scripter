param(
    [string]$InstallDir = "C:\ResolveBridge",
    [switch]$CreateAutostart
)

$ErrorActionPreference = "Stop"

Write-Host "Resolve Bridge Setup fuer festen Windows-Schnittplatz" -ForegroundColor Cyan
Write-Host "Installationsordner: $InstallDir"

function Find-Python {
    $candidates = @(
        "C:\Users\MarkV\AppData\Local\Programs\Python\Python314\python.exe",
        "$env:LOCALAPPDATA\Programs\Python\Python314\python.exe",
        "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe",
        "$env:LOCALAPPDATA\Programs\Python\Python312\python.exe",
        "$env:LOCALAPPDATA\Programs\Python\Python311\python.exe"
    )

    foreach ($candidate in $candidates) {
        if (Test-Path $candidate) {
            return (Resolve-Path $candidate).Path
        }
    }

    $commands = @("py", "python")
    foreach ($cmd in $commands) {
        try {
            $resolved = (Get-Command $cmd -ErrorAction Stop).Source
            if ($resolved) { return $resolved }
        } catch {}
    }

    throw "Python wurde nicht gefunden. Bitte Python 3 installieren und danach dieses Setup erneut starten."
}

New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$LocalBridge = Join-Path $ScriptDir "resolve_bridge.py"
$TargetBridge = Join-Path $InstallDir "resolve_bridge.py"

if (Test-Path $LocalBridge) {
    Copy-Item $LocalBridge $TargetBridge -Force
    Write-Host "resolve_bridge.py aus dem Setup-Ordner kopiert."
} else {
    Write-Host "resolve_bridge.py wird von resolve.haidefinition.de heruntergeladen."
    Invoke-WebRequest -Uri "https://resolve.haidefinition.de/downloads/resolve_bridge.py" -OutFile $TargetBridge
}

$PythonExe = Find-Python
Write-Host "Python gefunden: $PythonExe" -ForegroundColor Green

Write-Host "Installiere Python-Abhaengigkeiten: flask, flask-cors"
& $PythonExe -m ensurepip --upgrade | Out-Host
& $PythonExe -m pip install --upgrade pip | Out-Host
& $PythonExe -m pip install flask flask-cors | Out-Host

$StarterPath = Join-Path $InstallDir "start_resolve_bridge.cmd"
$StarterContent = @"
@echo off
title Resolve Bridge - DaVinci Resolve Local API
cd /d "$InstallDir"
"$PythonExe" resolve_bridge.py
pause
"@
Set-Content -Path $StarterPath -Value $StarterContent -Encoding ASCII

$ReadmePath = Join-Path $InstallDir "README_STARTEN.txt"
$ReadmeContent = @"
Resolve Bridge fuer DaVinci Resolve
===================================

Start:
1. DaVinci Resolve oeffnen.
2. Projekt und Timeline laden.
3. Diese Datei per Doppelklick starten:
   $StarterPath
4. Danach im Browser nutzen:
   https://resolve.haidefinition.de/

Status-Test:
http://127.0.0.1:5050/status

Wichtig:
Das Konsolenfenster muss offen bleiben. Wenn es geschlossen wird, ist die lokale Bridge beendet.
"@
Set-Content -Path $ReadmePath -Value $ReadmeContent -Encoding UTF8

$Desktop = [Environment]::GetFolderPath("Desktop")
$ShortcutPath = Join-Path $Desktop "Resolve Bridge starten.lnk"
$WshShell = New-Object -ComObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)
$Shortcut.TargetPath = $StarterPath
$Shortcut.WorkingDirectory = $InstallDir
$Shortcut.Description = "Startet die lokale DaVinci Resolve Python Bridge"
$Shortcut.Save()
Write-Host "Desktop-Verknuepfung erstellt: $ShortcutPath" -ForegroundColor Green

if ($CreateAutostart) {
    $Startup = [Environment]::GetFolderPath("Startup")
    $AutostartShortcutPath = Join-Path $Startup "Resolve Bridge starten.lnk"
    $AutoShortcut = $WshShell.CreateShortcut($AutostartShortcutPath)
    $AutoShortcut.TargetPath = $StarterPath
    $AutoShortcut.WorkingDirectory = $InstallDir
    $AutoShortcut.Description = "Startet die lokale DaVinci Resolve Python Bridge beim Windows-Login"
    $AutoShortcut.Save()
    Write-Host "Autostart-Verknuepfung erstellt: $AutostartShortcutPath" -ForegroundColor Green
}

Write-Host ""
Write-Host "Setup abgeschlossen." -ForegroundColor Green
Write-Host "Starte kuenftig per Desktop-Verknuepfung: Resolve Bridge starten"
Write-Host "Oder direkt: $StarterPath"
Write-Host ""
Write-Host "Zum sofortigen Start Enter druecken, oder Fenster schliessen."
Read-Host | Out-Null
& $StarterPath
