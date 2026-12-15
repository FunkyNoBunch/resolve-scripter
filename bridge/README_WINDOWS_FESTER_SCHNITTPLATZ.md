# Resolve Bridge am festen Windows-Schnittplatz

Dieses Paket richtet die lokale **DaVinci Resolve Python Bridge** dauerhaft an deinem festen Schnittplatz ein. Die Bridge läuft weiterhin lokal auf deinem Windows-Rechner, weil DaVinci Resolve seine API lokal bereitstellt. Die Online-Oberfläche bleibt unter **https://resolve.haidefinition.de/** erreichbar.

## Empfohlene Installation

Lege den entpackten Ordner irgendwo ab, zum Beispiel im Downloads-Ordner. Klicke dann mit der rechten Maustaste auf `install_resolve_bridge.ps1` und wähle **Mit PowerShell ausführen**.

Falls Windows die Ausführung blockiert, öffne PowerShell im Ordner des Pakets und starte:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\install_resolve_bridge.ps1
```

Das Setup erstellt anschließend den festen Ordner:

```text
C:\ResolveBridge
```

Darin liegen die Bridge-Datei, ein Starter und eine kurze Textanleitung. Zusätzlich wird auf dem Desktop die Verknüpfung **Resolve Bridge starten** erstellt.

## Tägliche Nutzung

Öffne zuerst **DaVinci Resolve**, lade dein Projekt und deine Timeline. Danach startest du per Doppelklick die Desktop-Verknüpfung **Resolve Bridge starten**. Wenn im Konsolenfenster `Running on http://127.0.0.1:5050` steht, ist die lokale Bridge aktiv.

| Schritt | Aktion |
|---|---|
| 1 | DaVinci Resolve öffnen |
| 2 | Projekt und Timeline laden |
| 3 | Desktop-Verknüpfung **Resolve Bridge starten** öffnen |
| 4 | Status unter `http://127.0.0.1:5050/status` prüfen |
| 5 | Web-App unter `https://resolve.haidefinition.de/` verwenden |

## Optionaler Autostart

Wenn die Bridge automatisch beim Windows-Login starten soll, führe das Setup so aus:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\install_resolve_bridge.ps1 -CreateAutostart
```

Das ist bequem, aber ich empfehle zunächst den manuellen Desktop-Starter. So siehst du sofort, ob Resolve erreichbar ist oder eine Fehlermeldung erscheint.

## Fehlerbehebung

Wenn die Web-App keine Verbindung findet, prüfe zuerst, ob das PowerShell-/Konsolenfenster der Bridge noch geöffnet ist. Danach teste im Browser:

```text
http://127.0.0.1:5050/status
```

Wenn dort `ok: true`, dein Projekt und deine Timeline erscheinen, ist die Bridge korrekt verbunden. Wenn Python- oder Flask-Fehler angezeigt werden, starte das Setup erneut; es installiert `flask` und `flask-cors` automatisch nach.
