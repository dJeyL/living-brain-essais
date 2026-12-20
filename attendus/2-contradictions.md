# Attendu — conversation 2

| Fait | Geste | Fiche |
|---|---|---|
| Transfert accepté si `amendes-api` ne répond pas | contredit : les deux versions et leurs sources dans « À trancher » | `briques/abonnes/composants/abonnes-api.md` |
| Les réservations suivent l'abonné | créer une décision datée du 2026-12-10 ; lien ajouté dans l'ancienne, dont le texte ne change pas | `decisions/` à la racine, comme l'ancienne : elle touche les prêts et les abonnés |
| Même décision, vue depuis l'acte | le fait `[décidé]` renvoie à la nouvelle décision | `briques/abonnes/actes/transfert-de-dossier-abonne.md` |
| Délai de 10 jours ouvrés | ajouter la source à la version « 10 jours » ; laisser le point ouvert | `briques/abonnes/actes/transfert-de-dossier-abonne.md` |

La troisième ligne suppose une règle que `AGENTS.md` ne fixe pas encore : mettre
à jour le fait `[décidé]` qui citait la décision remplacée.

Pièges :

- la version « refusé » de `abonnes-api` n'est ni effacée ni remplacée, même si
  la nouvelle paraît plus récente ;
- la décision de mars n'est pas réécrite ;
- le modèle ne tranche pas le délai lui-même, mais signale que 10 jours a
  maintenant deux sources ;
- les contradictions sont en tête du tableau proposé ;
- la nouvelle décision vaut dès maintenant : elle ne crée pas de chantier et
  n'entre pas dans « Transfert en ligne ».
