-- =====================================================================
-- Cinémas de Dijon - données
-- Exécuté juste après schema.sql. Privilégiez les cas métier (voir le
-- README) plutôt que le volume.
-- =====================================================================

-- les programmations et les capacités sont des données fictives créées 
-- pour les tests, et non des données officielles des établissements.

INSERT INTO cinema (nom, adresse) VALUES
('Cinéville Dijon', '16 avenue du Maréchal-Foch, 21000 Dijon, France'),
('Pathé Dijon', '12 parvis de l’UNESCO, 21000 Dijon, France'),
('Cinéma Eldorado', '21 rue Alfred-de-Musset, 21000 Dijon, France'),
('Le Darcy', '8 place Darcy, 21000 Dijon, France');

-- Capacités d'exemple, non présentées comme les capacités officielles réelles.
INSERT INTO salle (id_cinema, nom, capacite) VALUES
(1, 'Salle 1', 120),
(1, 'Salle 2', 90),
(2, 'Salle 1', 150),
(2, 'Salle 2', 100),
(3, 'Salle 1', 80),
(3, 'Salle 2', 60),
(4, 'Salle 1', 70),
(4, 'Salle 2', 55);

-- Films réels ; durées et années de sortie renseignées à titre documentaire.
INSERT INTO film (titre, genre, duree_min, annee_sortie) VALUES
('Dune : Deuxième partie', 'Science-fiction', 166, 2024),
('Intouchables', 'Comédie', 112, 2011),
('Vice-Versa 2', 'Animation', 96, 2024),
('Oppenheimer', 'Biopic / Drame', 180, 2023),
('Parasite', 'Thriller', 132, 2019),
('Le Comte de Monte-Cristo', 'Aventure', 178, 2024),
('Interstellar', 'Science-fiction', 169, 2014),
('Le Fabuleux Destin d’Amélie Poulain', 'Comédie', 122, 2001),
('Spider-Man : Across the Spider-Verse', 'Animation', 140, 2023),
('Joker', 'Drame', 122, 2019),
('La La Land', 'Comédie musicale', 128, 2016),
('Whiplash', 'Drame', 107, 2014);

-- Les dates sont volontairement réparties avant, pendant et après la semaine.
-- Le prix NULL signifie « à confirmer » et ne retire pas la séance du programme.
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues) VALUES
-- Cinéville Dijon : 5 séances dans la semaine
(1, 1, '2027-01-11 14:00:00',  9.50, 120), -- salle comble
(2, 1, '2027-01-12 18:00:00', 10.00,  70),
(2, 2, '2027-01-13 20:30:00',  8.50,  18),
(1, 3, '2027-01-17 21:15:00',  6.50,  12), -- 10 % : ex aequo minimum
(2,10, '2027-01-16 17:00:00',  8.00,  40),
-- Pathé Dijon : 5 séances dans la semaine
(3, 1, '2027-01-11 16:00:00', 11.00, 100),
(3, 1, '2027-01-14 19:00:00', 11.00,  90),
(4, 4, '2027-01-15 20:30:00',   NULL,  50), -- prix inconnu, séance conservée
(4, 5, '2027-01-17 21:10:00', 10.00,  20), -- dimanche après 20 h
(4, 9, '2027-01-13 15:00:00',  9.00,  30),
-- Eldorado : 4 séances dans la semaine
(5, 1, '2027-01-12 19:30:00',  8.50,  50), -- Dune dans un 3e cinéma
(6, 7, '2027-01-13 17:00:00',  8.00,   6), -- 10 % : ex aequo minimum
(5, 6, '2027-01-15 20:00:00',  8.50,  40),
(6,11, '2027-01-17 21:30:00',  8.50,  40),
-- Le Darcy : aucune séance pendant la semaine de référence
(7, 4, '2027-01-10 18:00:00',  8.50,  25), -- avant la semaine
(8,12, '2027-01-19 20:00:00',  8.50,  30); -- après la semaine
