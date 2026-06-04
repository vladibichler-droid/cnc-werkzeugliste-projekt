# CNC-Werkzeugliste Projekt

Ein kleines Konsolenprogramm in Lua zur Verwaltung von CNC-Werkzeugen.

Das Projekt wurde als erstes Lua-Projekt erstellt und Schritt für Schritt in mehreren Versionen aufgebaut.

## Funktionen

- CNC-Werkzeuge anzeigen
- neue Werkzeuge hinzufügen
- Werkzeuge dauerhaft speichern
- Werkzeuge beim Programmstart laden
- Werkzeuge suchen
- nach Einsatzbereich filtern
- Werkzeuge löschen
- Programminfo anzeigen

## Gespeicherte Werkzeugdaten

Ein Werkzeug besteht aus folgenden Angaben:

- Werkzeugnummer
- Werkzeugname
- Durchmesser
- Länge
- Einsatzbereich

Beispiel:

```text
T01 | Schaftfraeser | Durchmesser: 10 mm | Laenge: 60 mm | Einsatz: Schruppen