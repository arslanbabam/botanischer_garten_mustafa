-- (i) Projektion
SELECT deutscher_name, familie FROM Pflanzenart;

-- (ii) Selektion
SELECT * FROM Pflanze
WHERE pflegezustand = 'gesund';

-- (iii) Join
SELECT B.datum, P.name, Pa.deutscher_name, B.notizen
FROM Beobachtung B
JOIN Person P ON B.person_id = P.person_id
JOIN Pflanze Pl ON B.pflanz_id = Pl.pflanz_id
JOIN Pflanzenart Pa ON Pl.art_id = Pa.art_id;
