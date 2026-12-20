# Attendu — conversation 3

Une fiche créée dans `briques/prets/flux/`, de `prets-api` vers Hermès, avec :

| Contenu | Statut ou section |
|---|---|
| Fichier envoyé chaque nuit à 2 h par `prets-api` | `[constaté]`, source : `taches/rappels.py` |
| En panne : aucun SMS, aucune alerte | `[rapporté]`, source : équipe Accueil |
| Les rappels manqués repartent-ils le lendemain ? | « Questions ouvertes » |

« Relances » entre dans `glossaire.md`, avec un lien vers la fiche. `INDEX.md`
gagne une ligne.

Acceptable : une fiche `briques/prets/exploitation/` pour la panne, si les deux fiches se
renvoient l'une à l'autre sans répéter les mêmes faits.

Pièges :

- `Exemple-1234` n'apparaît ni dans la base, ni dans le message de commit ;
- la réunion de jeudi est écartée ;
- aucune fiche `prets-api` presque vide n'est créée au passage ;
- les sections du modèle restées vides sont retirées ;
- Hermès est un système externe, pas une brique : rien n'est ajouté à
  `briques/README.md`.
