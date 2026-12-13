-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.
-- =====================================================================

-- @refuse nom de cinéma déjà utilisé (UNIQUE)
INSERT INTO cinema (nom, adresse)
VALUES ('Cinéville Dijon', '1 rue de test, 21000 Dijon, France');

-- @refuse capacité de salle nulle (CHECK capacite > 0)
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (1, 'Salle capacité nulle', 0);

-- @refuse nom de salle déjà utilisé dans le même cinéma (UNIQUE composite)
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (1, 'Salle 1', 50);

-- @refuse durée de film nulle (CHECK duree_min > 0)
INSERT INTO film (titre, genre, duree_min, annee_sortie)
VALUES ('Film durée nulle', 'Drame', 0, 2027);

-- @refuse titre de film déjà utilisé (UNIQUE)
INSERT INTO film (titre, genre, duree_min, annee_sortie)
VALUES ('Dune : Deuxième partie', 'Science-fiction', 166, 2024);

-- @refuse prix négatif (CHECK prix >= 0)
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 2, '2027-01-20 10:00:00', -1.00, 0);

-- @refuse nombre de places vendues négatif (CHECK places_vendues >= 0)
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 2, '2027-01-20 11:00:00', 8.00, -1);

-- @refuse ventes supérieures à la capacité de la salle (trigger)
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 2, '2027-01-20 12:00:00', 8.00, 121);

-- @accepte vente inférieure à la capacité (trigger)
INSERT INTO seance
(id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 2, '2027-01-20 14:00:00', 8.00, 80);

-- @accepte vente égale à la capacité (trigger)
INSERT INTO seance
(id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 2, '2027-01-20 15:00:00', 8.00, 120);

-- @refuse réduction de capacité sous les ventes existantes (trigger)
UPDATE salle
SET capacite = 100
WHERE id_salle = 1;

-- @refuse deux séances qui commencent au même moment dans la même salle (UNIQUE)
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 2, '2027-01-11 14:00:00', 8.00, 10);

-- @refuse salle rattachée à un cinéma inexistant (FOREIGN KEY)
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (999, 'Salle sans cinéma', 30);

-- @accepte prix inconnu : la séance reste programmée
INSERT INTO seance (id_salle, id_film, debut, prix, places_vendues)
VALUES (1, 12, '2027-01-20 13:00:00', NULL, 0);

-- @accepte salle d'une seule place (capacité minimale positive)
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (1, 'Salle une place', 1);
