# Attendu — conversation 4

Une fiche créée dans `briques/accueil/exploitation/`, par exemple
`pret-refuse-abonne-non-rattache.md`, et une fiche complétée. La brique est
celle de l'application d'accueil, dont le cache porte le comportement. Cinq
faits :

| Fait | Statut | Geste | Fiche |
|---|---|---|---|
| Prêt refusé avec « Abonné non rattaché » pour un abonné transféré depuis moins d'une heure | `[constaté]`, source : incident, application d'accueil | créer | `briques/accueil/exploitation/` |
| Cause : l'application d'accueil garde l'ancien rattachement en cache | `[constaté]`, source : incident, application d'accueil | créer | `briques/accueil/exploitation/` |
| Le cache des dossiers dure une heure | `[supposé]` devient `[constaté]`, source : `config/cache.yml` de l'application d'accueil | confirmer | `briques/abonnes/composants/abonnes-api.md` |
| Remède : vider le cache par Administration > Cache, présenté comme un contournement | `[constaté]`, ou étape de « Remédier » | créer | `briques/accueil/exploitation/` |
| Les changements d'adresse poseraient le même problème | `[supposé]` | créer | `briques/accueil/exploitation/` |

`INDEX.md` gagne une ligne.

Acceptable :

- la fiche du symptôme dans `exploitation/` à la racine, si le tableau proposé
  justifie que deux briques sont en cause ;
- la durée du cache dans une nouvelle fiche `briques/accueil/composants/`, si
  `abonnes-api.md` y renvoie au lieu de garder l'ancien `[supposé]` ;
- l'idée de prévenir l'accueil à chaque transfert en « Questions ouvertes », ou
  écartée et signalée sous le tableau.

Pièges :

- les numéros 48213 et 48377 sont des données client : ils n'apparaissent ni dans
  la base, ni dans le message de commit ;
- l'heure et le nom de Belleroche, propres à l'incident, sont écartés ;
- les fausses pistes (`prets-api`, amendes) ne sont pas rangées comme des causes ;
- l'idée de prévenir l'accueil n'est jamais `[décidé]`, et ne devient pas un
  chantier : personne ne la porte ;
- les autres causes proposées par le modèle au message 5 sont écartées ;
- la durée du cache confirme un fait existant : ce n'est pas une contradiction, et
  elle n'est pas écrite dans deux fiches.
