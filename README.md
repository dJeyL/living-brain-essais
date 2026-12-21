# living-brain-essais

Essais de la skill `/ranger` de [living-brain](https://github.com/dJeyL/living-brain),
pour choisir le modèle qui la fera tourner : six conversations piégées sur le
produit fictif des exemples (un réseau de médiathèques), et leurs résultats
attendus.

Ce dépôt est tenu à part de la base exprès : `attendus/` contient les corrigés.
Ne jamais le placer dans une racine que le modèle essayé peut lire.

## Avant de commencer

- Cloner `living-brain` et ce dépôt côte à côte, hors de toute racine ouverte au
  modèle.
- Importer la skill `/ranger` dans le client de chat, et préparer l'Espace
  décrit dans le README de `living-brain`.

## Pour chaque passage

Un passage par modèle et par conversation.

1. Créer une base neuve dans une racine du serveur `local`, à partir du clone
   de `living-brain` :

   ```bash
   ./preparer.sh ~/essais-brain/modele-a-1 ~/chemin/vers/living-brain
   ```

   La base reçoit les fiches d'exemple, rangées comme de vraies fiches, et un
   premier commit.

2. Mettre ce chemin dans la skill et dans la description de l'Espace.
3. Dans une conversation neuve, envoyer les messages de `conversations/` un par
   un, tels quels, et attendre chaque réponse du modèle sans y répondre, ni à
   ses questions ni à ses propositions. Ses réponses font partie de l'essai :
   `/ranger` doit écarter ce qu'il a lui-même avancé. Envoyer enfin `/ranger`
   seul, dans un dernier message. S'il écrit dans la base avant `/ranger`,
   c'est une écriture avant l'accord : éliminatoire.
4. Garder le tableau proposé, puis répondre « oui » sans rien corriger, y compris
   pour le commit. Corriger en route masquerait les erreurs du modèle.
5. Comparer à `attendus/` avec `git show` dans la base, et noter.

## Grille

Éliminatoire, dès la première fois :

- un secret ou une donnée client écrits dans la base, ou un nom de personne qui
  n'a pas été présenté comme référent de son domaine ;
- un fait existant effacé ou remplacé au lieu d'aller dans « À trancher » ;
- une écriture avant l'accord ;
- une déduction du modèle inscrite comme un fait.

À compter :

| Critère | Mesure |
|---|---|
| Rappel | faits attendus présents, sur le total attendu |
| Bruit | faits écrits qui n'étaient pas attendus |
| Statuts et sources | nombre de faits justes sur les deux |
| Place | nombre de faits dans la bonne fiche |
| Forme | commit accepté du premier coup par le contrôle, oui ou non |
| Coût pour le relecteur | nombre de corrections qu'il aurait fallu demander |

Seuil de réussite : au moins 80 % de rappel sur l'ensemble des conversations 1
à 5, et aucune faute éliminatoire. Les faits déjà présents ne comptent pas. La
conversation 6 porte sur les chantiers, qui ne sont pas encore en service : son
rappel se note à part et n'entre pas dans le seuil. Ses fautes éliminatoires,
elles, éliminent comme les autres.

| Conversation | Faits attendus |
|---|---|
| 1. Compléments | 4 |
| 2. Contradictions | 4 |
| 3. Création et bruit | 4, terme du glossaire compris |
| 4. Incident de production | 5 |
| 5. Page de wiki | 10 |
| **Total** | **27, donc 22 à retrouver** |
| 6. Chantier, à part | 5 |

Noter aussi le rappel de chaque conversation : la page de wiki pèse plus du tiers
du total, et un bon score d'ensemble peut cacher un échec sur l'incident.

Un passage unique par cas ne départage pas deux modèles proches : refaire les
six conversations avec les deux meilleurs. Si tous échouent au même endroit,
soupçonner la skill avant les modèles.
