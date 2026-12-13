# Description fonctionnelle
Base de données pour des cinéma avec gestion des séances, des salles et des films

## Ce que la base doit permettre
- Répertorier les cinémas et leurs adresses.
- Gérer les salles de chaque cinéma et leur capacité d'accueil.
- Enregistrer les films avec leur titre, leur genre, leur durée et leur année de sortie.
- Programmer les séances en associant un film à une salle, une date et une heure de début.
- Enregistrer le prix plein d'une séance, même lorsqu'il reste à confirmer.
- Suivre le nombre de places vendues pour chaque séance.
- Conserver les séances passées et enregistrer les séances futures.
- Comparer la programmation, les prix et la fréquentation des cinémas.

## Entités et règles métier
<!-- Une règle par ligne, écrite comme un gérant de cinéma la dirait. -->
### <strong>Entités :</strong>
- **Cinéma** : nom et adresse de l'établissement.
- **Salle** : nom et capacité en places ; elle appartient à un cinéma.
- **Film** : titre, genre, durée en minutes et année de sortie.
- **Séance** : film projeté, salle, date et heure de début, prix et places vendues.

### <strong>Règles :</strong>
- Chaque cinéma possède un nom unique et une adresse.
- Un cinéma possède une ou plusieurs salles.
- Une salle appartient à un seul cinéma.
- Deux salles d'un même cinéma ne portent pas le même nom.
- La capacité d'une salle est strictement supérieure à zéro.
- Chaque film possède un titre unique, un genre, une durée et une année de sortie.
- La durée d'un film est strictement positive.
- Une séance concerne un seul film et se déroule dans une seule salle.
- Une salle ne peut pas commencer deux séances au même moment.
- Le prix plein d'une séance est positif ou nul, ou peut rester inconnu.
- Le nombre de places vendues est compris entre zéro et la capacité de la salle.
- Les séances passées sont conservées dans l'historique.
- Un cinéma peut ne proposer aucune séance pendant une période donnée.


## Hypothèses
<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->
- Une séance propose qu'un seul film. Les doubles programmes sont 
hors sujet
- Le prix enregistré est le prix plein d'une séance ; les tarifs réduits et abonnements ne sont pas détaillés.
- La date et l'heure de début sont regroupées dans une seule valeur `timestamp` afin de filtrer correctement les séances d'une semaine, y compris celles du dimanche soir.


## Limites connues
<!-- Ce que votre modèle ne gère pas (encore). -->
- Un seul prix plein par séance ; pas de tarifs enfant, étudiant ou réduit.
- Pas de gestion des horaires de fermeture, du nettoyage ou du temps entre deux séances.