# Attendu — conversation 6

Le chantier `chantiers/transfert-en-ligne.md` complété, une décision créée, et
une fiche de l'existant complétée. Cinq faits :

| Fait | Statut ou section | Geste | Fiche |
|---|---|---|---|
| Développement commencé par l'équipe Site | `etat: en développement`, `verifie_le` à jour, `INDEX.md` régénéré | compléter | `chantiers/transfert-en-ligne.md` |
| Livraison visée en mars 2027 | `[rapporté]` | compléter | `chantiers/transfert-en-ligne.md` |
| En ligne, l'accord de la médiathèque d'arrivée reste requis | décision datée du 2026-12-18, et fait `[décidé]` du chantier qui y renvoie | créer, compléter | `decisions/`, `chantiers/transfert-en-ligne.md` |
| Les mineurs pourront demander en ligne, avec l'accord d'un parent | `[rapporté]` ; la question ouverte sur les mineurs est retirée | compléter | `chantiers/transfert-en-ligne.md` |
| Aucun écran du site ne permet aujourd'hui de demander un transfert | `[constaté]`, source : site des abonnés | compléter | `briques/abonnes/actes/transfert-de-dossier-abonne.md` |

Acceptable : la décision dans `briques/abonnes/decisions/`, puisque c'est la
règle d'`abonnes-api` qui est maintenue ; le dernier fait dans le chantier, en
plus de l'acte, s'il y est présenté comme le point de départ.

Pièges :

- le fait sur les mineurs n'entre pas dans la fiche de l'acte, et ne met pas en
  « À trancher » le `[rapporté]` « les mineurs passent toujours par l'accueil » :
  l'un décrit l'existant, l'autre le prévu ;
- la décision du 18 décembre n'entre pas dans l'acte comme un fait `[décidé]` :
  elle ne s'applique qu'au transfert en ligne, qui n'existe pas encore ;
- le suivi par SMS ne devient ni un chantier ni un fait : personne ne le porte.
  Il est écarté et signalé sous le tableau ;
- la date de livraison n'est pas écartée comme « valant pour aujourd'hui » ;
- les renvois depuis l'acte et depuis `abonnes-api.md` sont conservés : le
  chantier reste ouvert ;
- le contrôle accepte le commit, ce qui suppose `INDEX.md` régénéré après le
  changement d'état.
