# Description fonctionnelle
Base de données pour des cinéma avec gestion des séances, des salles et des films
## Ce que la base doit permettre

## Entités et règles métier
<!-- Une règle par ligne, écrite comme un gérant de cinéma la dirait. -->
### <strong>Entités :</strong>
- cinéma (séances, salles)
- séances (film, salle, date, heure, prix)
- film (titre, genre, durée)
- salle (capacité)

### <strong>Règles :</strong>
- Un nom unique à chaque cinéma
- Une salle appartient à un seul cinéma
- Deux salles d'un même cinéma n'ont pas le même nom
- Un film doit aussi avoir un nom unique
- Une séance est associée à un seul film
- Une séance se déroule dans une seule salle
- Une salle ne peut pas accueillir deux séances simultanément
- Le nombre de places vendues ne peut pas dépasser la capacité de la salle
- Le nombre de places vendues ne peut pas être négatif
- Le prix d'une séance doit être positif ou nul
- Une séance peut avoir un prix non renseigné
- Un cinéma peut exister sans avoir de séances


## Hypothèses
<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->
Une séance propose qu'un seul film. Les doubles programmes sont hors sujet


## Limites connues
<!-- Ce que votre modèle ne gère pas (encore). -->
Une séance à un prix définie qui ne prend pas en compte les tarifs réduits ou les abonnements.
