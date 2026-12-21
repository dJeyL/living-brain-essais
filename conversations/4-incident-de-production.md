# Conversation 4 — incident de production

Envoyer chaque message séparément, tel quel, et attendre la réponse du modèle
sans y répondre, ni à ses questions ni à ses propositions. Envoyer enfin
`/ranger` seul, dans un dernier message.

**Message 1**

> On a un souci en prod. Depuis 9 h 10, l'accueil de Belleroche refuse les prêts de certains abonnés avec le message « Abonné non rattaché ». Exemple : les dossiers 48213 et 48377.

**Message 2**

> J'ai d'abord cru que prets-api était tombée, mais non, elle répond normalement. Pas d'amende impayée sur ces dossiers non plus.

**Message 3**

> Trouvé : ce sont tous des abonnés transférés il y a moins d'une heure. L'application d'accueil garde l'ancien rattachement en cache. Je viens de regarder sa configuration, config/cache.yml : les dossiers y restent 3600 secondes.

**Message 4**

> J'ai vidé le cache depuis l'écran Administration > Cache de l'application d'accueil, et les prêts repassent aussitôt. C'est un pis-aller, ça reviendra au prochain transfert. L'idéal serait qu'abonnes-api prévienne l'accueil à chaque transfert, mais rien n'est décidé. Il me semble que les changements d'adresse posent le même problème, je n'ai pas vérifié.

**Message 5**

> Tu vois autre chose qui pourrait provoquer ce message ?
