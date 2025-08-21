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
