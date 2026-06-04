# CHANGELOG

Alle wichtigen Änderungen am **CNC-Werkzeugliste Projekt** werden in dieser Datei dokumentiert.

## Version 9 - Abschlussversion

### Hinzugefügt
- Programminfo eingebaut
- finales Menü erstellt
- Abschlussversion von `main.lua` erstellt

### Geändert
- Menüpunkt zum Beenden auf `8` verschoben
- Menüstruktur sauberer gemacht
- Titel mit Hinweis auf Lua-Abschlussversion ergänzt

### Ergebnis
- Projekt ist als fertige Lua-Konsolenanwendung abgeschlossen

## Version 8 - Werkzeug löschen

### Hinzugefügt
- Werkzeug löschen
- Sicherheitsabfrage vor dem Löschen
- automatische Speicherung nach dem Löschen

### Ergebnis
- Werkzeuge können dauerhaft aus der Liste entfernt werden

## Version 7 - Nach Einsatzbereich filtern

### Hinzugefügt
- Filterfunktion nach Einsatzbereich
- neuer Menüpunkt für Einsatzbereich-Filter

### Ergebnis
- Werkzeuge können gezielt nach Einsatzbereich angezeigt werden

## Version 6 - Werkzeuge suchen

### Hinzugefügt
- Suchfunktion für Werkzeuge
- Suche nach Werkzeugnummer, Name, Durchmesser, Länge und Einsatzbereich
- Trefferanzahl

### Ergebnis
- Werkzeuge können schnell gefunden werden

## Version 5 - Startmeldung und saubereres Laden

### Hinzugefügt
- Startmeldung beim Programmstart
- Anzeige, ob Werkzeuge geladen wurden
- Anzeige der Anzahl geladener Werkzeuge

### Ergebnis
- Das Programm zeigt verständlicher an, ob Daten geladen wurden

## Version 4 - Werkzeugliste dauerhaft speichern

### Hinzugefügt
- Speicherdatei `tools.txt`
- Werkzeuge speichern
- Werkzeuge beim Start laden
- automatisches Speichern beim Hinzufügen und Beenden

### Ergebnis
- Werkzeugdaten bleiben nach dem Neustart erhalten

## Version 3 - Neues Werkzeug hinzufügen

### Hinzugefügt
- Eingabe neuer Werkzeuge
- Werkzeugnummer
- Werkzeugname
- Durchmesser
- Länge
- Einsatzbereich

### Ergebnis
- Eigene Werkzeuge können während der Laufzeit hinzugefügt werden

## Version 2 - Beispiel-Werkzeuge anzeigen

### Hinzugefügt
- feste Beispiel-Werkzeugliste
- Anzeige mehrerer Werkzeuge
- Anzahl der Werkzeuge

### Ergebnis
- Erste Werkzeugdaten werden im Terminal angezeigt

## Version 1 - Grundprogramm mit Titel und Menü

### Hinzugefügt
- Programmtitel
- Hauptmenü
- Benutzereingabe
- Programm beenden

### Ergebnis
- Grundgerüst für das Lua-Projekt wurde erstellt