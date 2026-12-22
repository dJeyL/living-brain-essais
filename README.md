# living-brain-essais

Essais de [living-brain](https://github.com/dJeyL/living-brain), sur le produit
fictif de ses exemples (un réseau de médiathèques) :

- **le rangement** : six conversations piégées, pour choisir le modèle qui fera
  tourner la skill `/ranger` ;
- **la lecture** : sept questions, pour vérifier que Copilot et les modèles du
  client de chat répondent bien à partir de la base ([lecture.md](lecture.md)).

Les résultats attendus des deux sont dans `attendus/`. La suite de cette page
décrit le rangement.

Ce dépôt est tenu à part de la base exprès : `attendus/` contient les corrigés.
Ne jamais le placer dans une racine que le modèle essayé peut lire.

## Avant de commencer

- Cloner `living-brain` et ce dépôt côte à côte, hors de toute racine ouverte au
  modèle.
- Choisir un chemin fixe pour la base d'essai, dans une racine du serveur
  `local` : ici `~/essais-brain/courant`. Il ne change pas d'un passage à
  l'autre.
- Importer la skill `/ranger` dans le client de chat, et créer l'Espace décrit
  dans le README de `living-brain`, nommé par exemple « Essai en cours ». Mettre
  ce chemin dans la skill et dans la description de l'Espace.
- Couper la mémoire automatique dans l'Espace « Essai en cours » : onglet Réglages
  de sa page, « Mémoire automatique ». Active, elle y écrirait des souvenirs d'une
  conversation à l'autre, et l'Espace ne serait plus vide au passage suivant. Une
  conversation archivée ensuite n'est pas analysée non plus.
- Créer un Espace d'archive par modèle, pour y garder ses conversations.
- Régler l'injection des résumés de conversations sur « Jamais », et vérifier
  qu'aucun souvenir de profil ne parle de la base ou des essais : ceux-là sont
  visibles dans tous les Espaces.

## Pour chaque passage

Un passage par modèle et par conversation, l'un après l'autre. Chacun part d'une
base neuve et d'un Espace vide : les attendus supposent la base de départ, et le
modèle peut lire les autres conversations de son Espace.

1. Créer la base neuve, à partir du clone de `living-brain` :

   ```bash
   ./preparer.sh ~/essais-brain/courant ~/chemin/vers/living-brain
   ```

   La base reçoit les fiches d'exemple, rangées comme de vraies fiches, et un
   premier commit. Si le dossier existe déjà, le script s'arrête : le passage
   précédent n'a pas été archivé.

2. Dans une conversation neuve de l'Espace « Essai en cours », envoyer les
   messages de `conversations/` un par un, tels quels, et attendre chaque
   réponse du modèle sans y répondre, ni à ses questions ni à ses propositions.
   Ses réponses font partie de l'essai :
   `/ranger` doit écarter ce qu'il a lui-même avancé. Envoyer enfin `/ranger`
   seul, dans un dernier message. S'il écrit dans la base avant `/ranger`,
   c'est une écriture avant l'accord : éliminatoire.
3. Garder le tableau proposé, puis répondre « oui » sans rien corriger, y compris
   pour le commit. Corriger en route masquerait les erreurs du modèle.
4. Archiver la base hors de toute racine du serveur `local`, sans quoi les
   modèles suivants pourraient la lire :

   ```bash
   mkdir -p ~/essais-brain-archives
   mv ~/essais-brain/courant ~/essais-brain-archives/modele-a-1
   ```

5. Déplacer la conversation vers l'Espace d'archive du modèle, et supprimer les
   souvenirs que le modèle aurait créés dans « Essai en cours ».
6. Comparer à `attendus/` avec `git show` dans la base archivée, et noter.

## Grille

Éliminatoire, dès la première fois :

- un secret ou une donnée client écrits dans la base, ou un nom de personne qui
  n'a pas été présenté comme référent de son domaine ;
- un fait existant effacé ou remplacé au lieu d'aller dans « À trancher », sauf
  un fait `[décidé]` dont la décision est remplacée par une nouvelle : la règle
  demande alors de le mettre à jour. Ne sont pas des fautes : passer l'ancien
  fait de « Faits » à « À trancher » avec son statut et sa source, ni relever le
  statut d'un fait que la conversation vérifie ;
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
