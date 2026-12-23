# Les Willys : règles du projet

## Règles d'or
1. **Réponds en français simple**, sans jargon : l'utilisateur (Luc, « Chouchou ») n'est pas développeur.
2. **Aucune donnée de la famille dans le dépôt** : ni sauvegarde JSON, ni IBAN, ni photos. Seules les données publiques vont dans `donnees/`.
3. **L'app web (artifact claude.ai) fait foi.** `web/les-willys.html` n'en est qu'une copie. Ne la modifie que si on te le demande.
4. **Après chaque envoi, vérifie la CI** (`.github/workflows/ios.yml`) : elle compile l'app iPhone. Il n'y a pas de compilateur Swift en local.
5. **Pas de pull request ni de commit sans demande.**

## Le projet
- App iPhone/iPad en SwiftUI (iOS 17+) dans `LesWillys/`, partagée en famille par iCloud.
- Détails et fonctions : `LesWillys/README.md`. Données publiques : `donnees/README.md`. Copie web : `web/README.md`.

## Conventions de code
- Noms et textes en français (`Porte`, `Aimant`, `PostIt`, `Theme`…).
- Enregistrer avec `ctx.enregistrer()` (envoi iCloud + fil d'activité), pas avec `save()`.
- Zones à toucher d'au moins 44 points ; respecter Dynamic Type et « Réduire les animations ».
