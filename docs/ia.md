# Une proposition d'IA, vérifiée

1. **Prompt utilisé** (copié tel quel) :

salut, j'ai besoin de ton aide. Je fais une base de données SQL pour un projet scolaire. C'est une base sur des cinémas et je suis bloqué. J'ai une table salle avec une capacité et une table séance avec les places vendues. J'aimerais savoir comment je peux faire en sorte que le nombre de places vendues ne puisse pas dépasser la capacité de la salle.

2. **Proposition reçue** (extrait utile) :

Dans ton cas, la meilleure solution en SQL est d'utiliser un TRIGGER. C'est justement très pratique pour contrôler une règle entre plusieurs tables.
L'idée est simple : avant d'ajouter ou de modifier le nombre de places vendues dans une séance, SQL va vérifier que ce nombre ne dépasse pas la capacité de la salle associée.

Exemple fourni par l'IA :

    CREATE TRIGGER verifier_places
    BEFORE INSERT ON seance
    FOR EACH ROW
    BEGIN

        DECLARE capacite_salle INT;

        SELECT capacite
        INTO capacite_salle
        FROM salle
        WHERE id_salle = NEW.id_salle;

        IF NEW.places_vendues > capacite_salle THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Le nombre de places vendues dépasse la capacité de la salle';
        END IF;

    END //

    DELIMITER ;

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

J'ai vérifié que la solution permettait bien d'empêcher la vente d'un nombre de places supérieur à la capacité de la salle.

Pour cela, j'ai utilisé plusieurs situations :

- Une salle de 100 places avec 80 places vendues : l'enregistrement doit être accepté.

- Une salle de 100 places avec 100 places vendues : l'enregistrement doit être accepté.

- Une salle de 100 places avec 120 places vendues : l'enregistrement doit être refusé.

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

J'ai conservé l'utilisation d'un Trigger, car c'est une solution adaptée pour vérifier une règle qui dépend de deux tables différentes.

En revanche, j'ai dû adapter le code proposé par l'IA, car l'exemple fourni utilisait une syntaxe MySQL alors que mon projet utilise PostgreSQL.

J'ai donc utilisé une fonction PL/pgSQL associée à un Trigger PostgreSQL.

J'ai également prévu un deuxième Trigger pour empêcher de diminuer la capacité d'une salle en dessous du nombre de places déjà vendues.

5. **Ce que j'aurais dû préciser dans le prompt** :

J'aurais dû préciser dès le départ que mon projet utilise PostgreSQL et non MySQL.

J'aurais également pu préciser les noms exacts de mes tables et de mes colonnes, ainsi que le fait que je souhaitais une solution simple à comprendre et adaptée à mon niveau.