-- =====================================================================
-- Cinémas de Dijon - schéma
-- Exécuté par le vérificateur sur une base vide, dans le schéma public.
-- Pas de CREATE SCHEMA, pas de CREATE DATABASE.
-- =====================================================================

-- Vos tables (CREATE TABLE ...) avec leurs contraintes.


-- ---------------------------------------------------------------------
-- Contrat imposé : ces trois vues, avec exactement ces noms de colonnes.
-- Le vérificateur calcule les résultats attendus à partir d'elles.
-- ---------------------------------------------------------------------
-- CREATE VIEW v_cinema AS SELECT ... AS cinema FROM ...;
-- CREATE VIEW v_film   AS SELECT ... AS film, ... AS genre, ... AS duree_min FROM ...;
-- CREATE VIEW v_seance AS SELECT ... AS cinema, ... AS salle, ... AS film,
--                                ... AS debut, ... AS capacite,
--                                ... AS places_vendues, ... AS prix
--                         FROM ...;

CREATE TABLE cinema (
    id_cinema integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom        text NOT NULL UNIQUE,
    adresse    text NOT NULL
);

CREATE TABLE salle (
    id_salle   integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cinema  integer NOT NULL REFERENCES cinema(id_cinema),
    nom        text NOT NULL,
    capacite   integer NOT NULL CHECK (capacite > 0),
    -- Un nom de salle est unique dans son cinéma, pas dans toute la ville.
    CONSTRAINT salle_nom_par_cinema_uk UNIQUE (id_cinema, nom)
);

CREATE TABLE film (
    id_film     integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titre       text NOT NULL UNIQUE,
    genre       text NOT NULL,
    duree_min   integer NOT NULL CHECK (duree_min > 0),
    annee_sortie integer NOT NULL CHECK (annee_sortie BETWEEN 1895 AND 2100)
);

CREATE TABLE seance (
    id_seance      integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_salle       integer NOT NULL REFERENCES salle(id_salle),
    id_film        integer NOT NULL REFERENCES film(id_film),
    debut          timestamp NOT NULL,
    -- la date et l'heure ont été regoupé dans le champ timestamp pour faciliter la recherche de période
    prix           numeric(6,2) CHECK (prix IS NULL OR prix >= 0),
    -- Le prix accepte le NULL car le prix peut être à confirmer
    places_vendues integer NOT NULL DEFAULT 0 CHECK (places_vendues >= 0),
    -- Le sujet interdit deux débuts de séance identiques dans une même salle.
    CONSTRAINT seance_salle_debut_uk UNIQUE (id_salle, debut)
);

-- La capacité appartient à SALLE alors que les ventes appartiennent à SEANCE.
-- Un CHECK SQL ne peut pas comparer directement deux tables : un trigger le fait.
CREATE FUNCTION verifier_places_vendues() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE
    capacite_salle integer;
BEGIN
    SELECT capacite INTO capacite_salle
    FROM salle
    WHERE id_salle = NEW.id_salle;

    IF capacite_salle IS NULL THEN
        RAISE EXCEPTION 'La salle % n''existe pas.', NEW.id_salle;
    END IF;

    IF NEW.places_vendues > capacite_salle THEN
        RAISE EXCEPTION 'Places vendues (%) supérieures à la capacité de la salle (%).',
            NEW.places_vendues, capacite_salle;
    END IF;
    RETURN NEW;
END;
$$;

--TRIGGER pour éviter les ventes supérieures à la capacité de la salle
CREATE TRIGGER seance_verifier_places_vendues
BEFORE INSERT OR UPDATE OF id_salle, places_vendues ON seance
FOR EACH ROW EXECUTE FUNCTION verifier_places_vendues();

-- Empêche de réduire la capacité d'une salle sous un nombre de places déjà vendu.
CREATE FUNCTION verifier_baisse_capacite() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE
    maximum_vendu integer;
BEGIN
    SELECT COALESCE(MAX(places_vendues), 0) INTO maximum_vendu
    FROM seance
    WHERE id_salle = NEW.id_salle;

    IF NEW.capacite < maximum_vendu THEN
        RAISE EXCEPTION 'La nouvelle capacité (%) est inférieure à des ventes déjà enregistrées (%).',
            NEW.capacite, maximum_vendu;
    END IF;
    RETURN NEW;
END;
$$;

-- TRIGGER pour éviter de réduire la capacité d'une salle sous un nombre de places déjà vendu
CREATE TRIGGER salle_verifier_baisse_capacite
BEFORE UPDATE OF capacite ON salle
FOR EACH ROW EXECUTE FUNCTION verifier_baisse_capacite();

-- ---------------------------------------------------------------------
-- Vues obligatoires
-- ---------------------------------------------------------------------
CREATE VIEW v_cinema AS
SELECT nom AS cinema
FROM cinema;

CREATE VIEW v_film AS
SELECT titre AS film, genre, duree_min
FROM film;

CREATE VIEW v_seance AS
SELECT
    c.nom AS cinema,
    sa.nom AS salle,
    f.titre AS film,
    s.debut,
    sa.capacite,
    s.places_vendues,
    s.prix
FROM seance s
JOIN salle sa ON sa.id_salle = s.id_salle
JOIN cinema c ON c.id_cinema = sa.id_cinema
JOIN film f ON f.id_film = s.id_film;