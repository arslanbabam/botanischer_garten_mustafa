# 🌱 Botanischer Garten – SQLite Projekt

Dieses Repository enthält eine SQLite-Datenbank für die Verwaltung eines Botanischen Gartens.
Es umfasst **Tabellen für Pflanzenarten, Pflanzenexemplare, Personen und Beobachtungen** sowie Beispieldaten und Abfragen.

## 📂 Inhalte
- **botanischer_garten.sql** – komplettes Schema, Inserts und Beispielabfragen
- **schema.sql** – Tabellendefinitionen
- **insert.sql** – Beispieldaten
- **queries.sql** – Beispielabfragen (Projektion, Selektion, Join)
- **erdplus_relationenmodell.txt** – in ERDPlus generiertes Relationenmodell (Text)
- **relationenmodell.drawio** – Relationenmodell (draw.io)
- **botanischer_garten.erd** – ERDPlus-Datei
- **botanischer_garten.db** – bereit erstellte SQLite-Datenbank
- **screenshots/** – Ergebnisse der Abfragen (bitte Ihre Screens hier ablegen)

## 🚀 Nutzung
1. Öffnen Sie [sqliteonline.com](https://sqliteonline.com/) oder verwenden Sie eine lokale SQLite-Installation.
2. Laden Sie **botanischer_garten.sql** hoch oder kopieren Sie den Inhalt in das SQL-Fenster.
3. Führen Sie die Abfragen aus und speichern Sie die Ergebnisse als Screenshots im Ordner **/screenshots** (lokal und anschließend ins Repo hochladen).

## 🧪 Beispielabfragen
**(i) Projektion**
```sql
SELECT deutscher_name, familie FROM Pflanzenart;
```

**(ii) Selektion**
```sql
SELECT * FROM Pflanze
WHERE pflegezustand = 'gesund';
```

**(iii) Join**
```sql
SELECT B.datum, P.name, Pa.deutscher_name, B.notizen
FROM Beobachtung B
JOIN Person P ON B.person_id = P.person_id
JOIN Pflanze Pl ON B.pflanz_id = Pl.pflanz_id
JOIN Pflanzenart Pa ON Pl.art_id = Pa.art_id;
```