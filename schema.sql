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
