# Resolve Scripter — lokale Python-3-Bridge

Diese Weboberfläche ist statisch und läuft online unter `resolve.haidefinition.de`. Die direkte Steuerung von DaVinci Resolve erfolgt lokal über die Python-3-Bridge, weil die offizielle Resolve-Python-API nur auf dem Rechner verfügbar ist, auf dem DaVinci Resolve läuft.

## Installation

```bash
python3 -m pip install flask flask-cors
python3 resolve_bridge.py
```

Unter Windows oder macOS muss DaVinci Resolve geöffnet sein. Falls `DaVinciResolveScript` nicht automatisch gefunden wird, nutzt die Bridge bereits Fallback-Pfade für macOS, Windows und Linux.

## Lokaler Test

Nach dem Start der Bridge ist der Status lokal erreichbar:

```text
http://127.0.0.1:5050/status
```

Die hochgeladene Bridge wurde mit Python 3 syntaktisch geprüft.
