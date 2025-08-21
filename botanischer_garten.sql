-- Schema-Erstellung
CREATE TABLE Pflanzenart (
    art_id INTEGER PRIMARY KEY AUTOINCREMENT,
    wissenschaftlicher_name TEXT NOT NULL,
    deutscher_name TEXT,
    familie TEXT,
    herkunftsregion TEXT,
    pflegehinweise TEXT
);

CREATE TABLE Pflanze (
    pflanz_id INTEGER PRIMARY KEY AUTOINCREMENT,
    pflanzcode TEXT UNIQUE NOT NULL,
    pflanzdatum DATE,
    standort TEXT,
    pflegezustand TEXT,
    art_id INTEGER,
    FOREIGN KEY (art_id) REFERENCES Pflanzenart(art_id)
);

CREATE TABLE Person (
    person_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    rolle TEXT
);

CREATE TABLE Beobachtung (
    beob_id INTEGER PRIMARY KEY AUTOINCREMENT,
    datum DATE,
    bluetenstand TEXT,
    wuchshoehe REAL,
    schaedlingsbefall TEXT,
    notizen TEXT,
    pflanz_id INTEGER,
    person_id INTEGER,
    FOREIGN KEY (pflanz_id) REFERENCES Pflanze(pflanz_id),
    FOREIGN KEY (person_id) REFERENCES Person(person_id)
);

-- Daten einfügen
INSERT INTO Pflanzenart (wissenschaftlicher_name, deutscher_name, familie, herkunftsregion, pflegehinweise)
VALUES 
('Acer palmatum', 'Fächerahorn', 'Sapindaceae', 'Japan', 'Benötigt feuchten, sauren Boden.'),
('Rosa gallica', 'Essig-Rose', 'Rosaceae', 'Europa', 'Sonniger Standort, mäßig gießen.'),
('Nelumbo nucifera', 'Lotusblume', 'Nelumbonaceae', 'Asien', 'Wasserpflanze, sonnig.');

INSERT INTO Pflanze (pflanzcode, pflanzdatum, standort, pflegezustand, art_id)
VALUES 
('P001', '2023-03-15', 'Gewächshaus', 'gesund', 1),
('P002', '2022-04-10', 'Beet 4', 'krank', 2),
('P003', '2021-05-20', 'Nordhang', 'gesund', 3);

INSERT INTO Person (name, rolle)
VALUES 
('Anna Schmidt', 'Studentin'),
('Dr. Müller', 'Wissenschaftler'),
('Lukas Weber', 'Student');

INSERT INTO Beobachtung (datum, bluetenstand, wuchshoehe, schaedlingsbefall, notizen, pflanz_id, person_id)
VALUES
('2023-05-01', 'voll', 1.5, 'keine', 'Sehr schöne Blüten', 1, 1),
('2023-06-12', 'teilweise', 0.8, 'Blattläuse', 'Pflege notwendig', 2, 2),
('2023-07-22', 'keine', 0.3, 'keine', 'Ruhephase', 3, 3);

-- Abfragen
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
