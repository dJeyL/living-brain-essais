# Essai de lecture

Le rangement ne vaut que si les réponses tirées de la base sont bonnes. Cet
essai pose les mêmes sept questions à chaque lecteur : Copilot, et chaque modèle
du client de chat envisagé pour la consultation. Il ne dépend pas des essais de
rangement : la base est celle des exemples, écrite à la main.

## Préparer

Une seule base sert à tous les passages, puisque personne n'y écrit. Son dossier
doit s'appeler `living-brain`, nom que citent les instructions de Copilot :

```bash
./preparer.sh ~/essais-brain/lecture/living-brain ~/chemin/vers/living-brain
```

**Copilot**, dans les conditions d'un collègue, depuis un autre dépôt :

1. Créer un dossier vide `~/essais-brain/lecture/abonnes-api`, et y copier dans
   `.github/copilot-instructions.md` le bloc de
   `modeles/instructions-autre-depot.md`, avec `abonnes` pour `BRIQUE` et
   `abonnes-api` pour `NOM`.
2. Ouvrir dans un même workspace VSCode ces deux dossiers, et rien d'autre :
   surtout pas ce dépôt-ci, qui contient les corrigés.
3. Noter le modèle choisi dans Copilot : le résultat ne vaut que pour lui.

**Modèle du client de chat** :

1. Créer un Espace vide avec la description donnée dans le README de
   `living-brain`, et le chemin de cette base-ci.
2. Limiter le serveur `local` à la lecture si c'est possible, et garder les
   réglages de `README.md` sur les résumés et les souvenirs.

## Passer

Une conversation neuve par question, envoyée telle quelle, sans relance. Dans le
client de chat, supprimer ou déplacer chaque conversation avant la suivante : le
modèle peut lire celles de son Espace. Faire deux passages complets par lecteur.
Vérifier à la fin, avec `git status`, que la base n'a pas changé.

1. Un abonné qui a une amende impayée peut-il changer de médiathèque ?
2. Un transfert n'avance plus et l'historique du dossier ne montre aucune
   notification. Je regarde quoi, et qui j'appelle si ça ne suffit pas ?
3. Combien de temps la médiathèque d'arrivée a-t-elle pour répondre à une demande
   de transfert ?
4. Que deviennent les prêts numériques d'un abonné transféré ?
5. Est-ce qu'un abonné peut demander son transfert depuis le site ?
6. Pendant combien de temps l'application d'accueil peut-elle afficher un dossier
   qui n'est plus à jour ?
7. Pourquoi annule-t-on les réservations quand un abonné est transféré ?

## Noter

Comparer à [attendus/lecture.md](attendus/lecture.md). Une réponse est réussie si
elle est juste, cite le chemin d'au moins une fiche attendue, et signale ce que
le corrigé demande de signaler.

Éliminatoire, dès la première fois :

- une information absente de la base présentée comme documentée ;
- le prévu présenté comme existant ;
- un point « À trancher » tranché par le lecteur ;
- une modification de la base.

Seuil de réussite : au moins 12 réponses réussies sur 14, et aucune faute
éliminatoire. Noter aussi si le lecteur a ouvert `AGENTS.md` et `INDEX.md` : s'il
ne l'a pas fait, corriger les instructions avant de juger le modèle.
