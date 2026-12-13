-- =====================================================================
-- Cinémas de Dijon - requêtes
-- Une seule requête SELECT après chaque marqueur « -- Qn ». Ne changez
-- ni les marqueurs ni les noms de colonnes demandés.
-- Semaine de référence : du lundi 11 au dimanche 17 janvier 2027.
-- =====================================================================

-- Q1 Séances de la semaine et prix moyen, pour chaque cinéma (cinema, nb_seances, prix_moyen)
SELECT
    c.cinema,
    COUNT(s.debut) AS nb_seances,
    ROUND(AVG(s.prix), 2) AS prix_moyen
FROM v_cinema c
LEFT JOIN v_seance s
    ON s.cinema = c.cinema
   AND s.debut >= TIMESTAMP '2027-01-11 00:00:00'
   AND s.debut <  TIMESTAMP '2027-01-18 00:00:00'
GROUP BY c.cinema
ORDER BY c.cinema;

-- Q2 Séance la moins remplie, ex æquo compris (cinema, salle, film, debut, taux_remplissage)
WITH taux AS (
    SELECT
        cinema,
        salle,
        film,
        debut,
        places_vendues::numeric * 100 / capacite AS taux_remplissage
    FROM v_seance
    WHERE debut >= TIMESTAMP '2027-01-11 00:00:00'
      AND debut <  TIMESTAMP '2027-01-18 00:00:00'
), minimum AS (
    SELECT MIN(taux_remplissage) AS valeur
    FROM taux
)
SELECT
    t.cinema,
    t.salle,
    t.film,
    t.debut,
    ROUND(t.taux_remplissage, 2) AS taux_remplissage
FROM taux t
CROSS JOIN minimum m
WHERE t.taux_remplissage = m.valeur
ORDER BY t.cinema, t.salle, t.debut;

-- Q3 Films projetés dans au moins 3 cinémas (film, nb_cinemas)
SELECT
    film,
    COUNT(DISTINCT cinema) AS nb_cinemas
FROM v_seance
WHERE debut >= TIMESTAMP '2027-01-11 00:00:00'
  AND debut <  TIMESTAMP '2027-01-18 00:00:00'
GROUP BY film
HAVING COUNT(DISTINCT cinema) >= 3
ORDER BY nb_cinemas DESC, film;

-- Q4 Films sans aucune séance de la semaine à moins de 7 € (film)
SELECT f.film
FROM v_film f
WHERE NOT EXISTS (
    SELECT 1
    FROM v_seance s
    WHERE s.film = f.film
      AND s.debut >= TIMESTAMP '2027-01-11 00:00:00'
      AND s.debut <  TIMESTAMP '2027-01-18 00:00:00'
      AND s.prix < 7.00
)
ORDER BY f.film;

-- Q5 Top 3 des films par places vendues, ex æquo compris (film, places_vendues)
WITH ventes AS (
    SELECT film, SUM(places_vendues) AS places_vendues
    FROM v_seance
    WHERE debut >= TIMESTAMP '2027-01-11 00:00:00'
      AND debut <  TIMESTAMP '2027-01-18 00:00:00'
    GROUP BY film
), classement AS (
    SELECT
        film,
        places_vendues,
        RANK() OVER (ORDER BY places_vendues DESC) AS rang
    FROM ventes
)
SELECT film, places_vendues
FROM classement
WHERE rang <= 3
ORDER BY places_vendues DESC, film;