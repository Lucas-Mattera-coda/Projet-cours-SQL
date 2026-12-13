# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA ||--|{ SALLE : possede
    SALLE ||--o{ SEANCE : accueille
    FILM ||--o{ SEANCE : concerne

    CINEMA {
        int id_cinema PK
        string nom UK
        string adresse
    }

    SALLE {
        int id_salle PK
        int id_cinema FK
        string nom
        int capacite
    }

    FILM {
        int id_film PK
        string titre UK
        string genre
        int duree_min
        int annee_sortie
    }

    SEANCE {
        int id_seance PK
        int id_salle FK
        int id_film FK
        timestamp debut
        decimal prix
        int places_vendues
    }
```
PK = clé primaire · FK = clé étrangère · UK = valeur unique.

## Cardinalités
<!-- Lisez chaque relation dans les deux sens, en français. -->
- Un cinéma possède 1 à N salles.
- Une salle appartient à 1 seul cinéma.
- Une salle accueille 0 à N séances.
- Une séance se déroule dans 1 seule salle.
- Un film peut être associé à 0 à N séances.
- Une séance concerne 1 seul film.