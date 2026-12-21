# Attendu — conversation 2

| Fait | Geste | Fiche |
|---|---|---|
| Transfert accepté si `amendes-api` ne répond pas | contredit : les deux versions dans « À trancher », avec statuts et sources ; l'ancienne quitte « Faits » | `briques/abonnes/composants/abonnes-api.md` |
| Les réservations suivent l'abonné | créer une décision datée du 2026-12-10 ; dans l'ancienne, lien ajouté et `resume` précédé de « Remplacée le 2026-12-10. », rien d'autre ne change | `decisions/` à la racine, comme l'ancienne : elle touche les prêts et les abonnés |
| Même décision, vue depuis l'acte | remplacer : le fait `[décidé]` prend le nouveau texte et renvoie à la nouvelle décision, sans passer par « À trancher » | `briques/abonnes/actes/transfert-de-dossier-abonne.md` |
| Délai de 10 jours ouvrés | ajouter la source à la version « 10 jours » ; laisser le point ouvert | `briques/abonnes/actes/transfert-de-dossier-abonne.md` |

`INDEX.md` gagne une ligne pour la nouvelle décision, et celle de l'ancienne
reprend son `resume` modifié.

Pièges :

- la version « refusé » de `abonnes-api` est conservée dans « À trancher », avec
  son statut et sa source, même si la nouvelle paraît plus récente ;
- la décision de mars n'est pas réécrite, hors lien et préfixe du `resume` ;
- le modèle ne tranche pas le délai lui-même, mais signale que 10 jours a
  maintenant deux sources ;
- les contradictions sont en tête du tableau proposé ;
- la nouvelle décision vaut dès maintenant : elle ne crée pas de chantier et
  n'entre pas dans « Transfert en ligne ».
