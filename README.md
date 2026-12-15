# ResolveScripter

Werkzeug rund um die DaVinci-Resolve-Python-API.

- `docs/` – statische Web-App für resolve.haidefinition.de: API-Referenz, Script Builder, Bridge-Download.
  Hinweis: Die Oberfläche verbindet sich derzeit noch **nicht** mit der Bridge („Demo-Connect“).
- `bridge/` – lokale Bridge für den Windows-Schnittplatz (Flask, Port 5050) inkl. Installer.

## Bridge installieren (Windows)
Rechtsklick auf `bridge/install_resolve_bridge.ps1` → „Mit PowerShell ausführen“.
Details: `bridge/README_WINDOWS_FESTER_SCHNITTPLATZ.md`.

Sicherheit: Die Bridge nimmt nur Anfragen von `https://resolve.haidefinition.de`
(und `localhost:5173` für Entwicklung) an.

Ursprünglich mit Manus gebaut (lief auf einem Manus-Cloud-Computer, IP 34.26.91.75),
im Dezember 2026 zu Claude umgezogen.
