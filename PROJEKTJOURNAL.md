# PROJEKTJOURNAL

## Projekt: CNC-Werkzeugliste Projekt

### Allgemeine Informationen

| Punkt | Inhalt |
|---|---|
| Projektname | CNC-Werkzeugliste Projekt |
| Sprache | Lua |
| Hauptdatei | main.lua |
| Speicherdatei | tools.txt |
| Dokumentation | README.md, CHANGELOG.md, PROJEKTJOURNAL.md |
| Status | Abgeschlossen |
| Abschlussversion | Version 9 |

## Ziel des Projekts

Das Ziel dieses Projekts war, die Programmiersprache Lua kennenzulernen und ein kleines, abgeschlossenes Konsolenprogramm zu erstellen.

Das Programm soll CNC-Werkzeuge verwalten können. Dazu gehören Werkzeugnummer, Werkzeugname, Durchmesser, Länge und Einsatzbereich.

## Warum dieses Projekt gewählt wurde

Das Projekt wurde gewählt, weil es einen praktischen Bezug zum CNC- und Metallbereich hat.

Außerdem eignet sich eine Werkzeugliste gut zum Lernen von Grundlagen:

- Eingaben
- Ausgaben
- Tabellen
- Funktionen
- Schleifen
- Bedingungen
- Speichern und Laden von Dateien

## Entwicklungsverlauf

### Version 1: Grundprogramm mit Titel und Menü

Es wurde ein erstes Grundprogramm erstellt.

Enthalten waren:

- Programmtitel
- Hauptmenü
- Benutzereingabe
- Beenden des Programms

Ergebnis: Das Grundgerüst lief erfolgreich.

### Version 2: Beispiel-Werkzeuge anzeigen

Es wurde eine feste Werkzeugliste mit Beispiel-Werkzeugen eingebaut.

Enthalten waren:

- Schaftfraeser
- Bohrer
- Senker

Ergebnis: Die Werkzeugliste konnte im Terminal angezeigt werden.

### Version 3: Neues Werkzeug hinzufügen

Das Programm wurde erweitert, damit eigene Werkzeuge eingegeben werden können.

Eingaben:

- Werkzeugnummer
- Werkzeugname
- Durchmesser
- Länge
- Einsatzbereich

Ergebnis: Neue Werkzeuge konnten während der Laufzeit hinzugefügt werden.

### Version 4: Werkzeugliste dauerhaft speichern

Die Speicherfunktion wurde eingebaut.

Enthalten waren:

- Datei `tools.txt`
- Speichern der Werkzeugliste
- Laden vorhandener Werkzeugdaten
- automatisches Speichern beim Hinzufügen und Beenden

Ergebnis: Werkzeugdaten bleiben nach dem Neustart erhalten.

### Version 5: Startmeldung und saubereres Laden

Das Laden wurde verständlicher gemacht.

Enthalten waren:

- Startmeldung
- Anzeige, ob Daten geladen wurden
- Anzeige der Anzahl geladener Werkzeuge
- Beispiel-Werkzeuge, falls keine Datei vorhanden ist

Ergebnis: Das Programm zeigt beim Start klarer an, was geladen wurde.

### Version 6: Werkzeuge suchen

Eine Suchfunktion wurde eingebaut.

Gesucht werden kann nach:

- Werkzeugnummer
- Werkzeugname
- Durchmesser
- Länge
- Einsatzbereich

Ergebnis: Werkzeuge können schnell gefunden werden.

### Version 7: Nach Einsatzbereich filtern

Eine gezielte Filterfunktion wurde eingebaut.

Gefiltert werden kann zum Beispiel nach:

- Bohren
- Schruppen
- Senken
- Planfraesen

Ergebnis: Werkzeuge können nach Einsatzbereich angezeigt werden.

### Version 8: Werkzeug löschen

Eine Löschfunktion wurde eingebaut.

Enthalten waren:

- Anzeige der Werkzeugliste
- Auswahl über Listen-Nummer
- Sicherheitsabfrage
- automatisches Speichern nach dem Löschen

Ergebnis: Werkzeuge können sicher entfernt werden.

### Version 9: Abschlussversion

Das Projekt wurde finalisiert.

Hinzugefügt wurde:

- Programminfo
- finales Menü
- sauberer Abschlussstand
- finale `main.lua`

Ergebnis: Das CNC-Werkzeugliste Projekt ist als erstes Lua-Projekt abgeschlossen.

## Gelernte Lua-Grundlagen

In diesem Projekt wurden folgende Lua-Grundlagen geübt:

- `print`
- `io.read`
- Variablen
- Tabellen
- Funktionen
- `if`, `elseif`, `else`
- `while`
- `for`
- `ipairs`
- `table.insert`
- `table.remove`
- `io.open`
- Dateien lesen
- Dateien schreiben
- einfache Textsuche mit `string.find`
- Groß- und Kleinschreibung mit `string.lower`

## Dateien im Projekt

```text
cnc-werkzeugliste-projekt/
├── main.lua
├── tools.txt
├── README.md
├── CHANGELOG.md
└── PROJEKTJOURNAL.md