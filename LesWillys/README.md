# Les Willys : l'app iPhone & iPad

Version native (Swift / SwiftUI) de l'artifact **Les Willys**. Même esprit « porte du frigo » :
fond émaillé, un aimant de couleur par personne, petits mots manuscrits.

## À retenir
- **iOS 17 minimum** (SwiftData, widgets interactifs).
- **La CI compile l'app à chaque envoi** (`.github/workflows/ios.yml`, simulateur + captures d'écran).
- **Aucune donnée de la famille dans le dépôt** : ni sauvegardes (exclues par `.gitignore`), ni IBAN.
  Les IBAN ne quittent jamais l'appareil de celui qui les a importés.
- **Partage par iCloud** (CloudKit), sans serveur ni abonnement ; en cas de conflit, la dernière modification gagne.
- L'app web (`../web`) reste la version de référence pour la famille.

## Fonctions

| Onglet | Contenu |
|---|---|
| **La famille** | Bannière photo du jour, « Cette semaine », nouveautés, qui est passé, petits mots (post-it), mur des petites (photos + ❤️ 😄 🤩), fil « Ça bouge à la maison » |
| **Calendrier** | Mois lundi→dimanche, vacances scolaires Belgique / Luxembourg et Fréjus, détail du jour, gardes, partage. Sur iPhone : pastilles de couleur, glissement pour changer de mois |
| **Cuisine** | « À manger cette semaine », frais, surgélateur tiroir par tiroir, **armoires rangées par catégorie** (ce qu'on a, ce qui manque, « À reclasser » assisté), boutons **Mangé** (règle du boni) et **Jeté**, recettes, **mode Thermomix**, produits de saison, boni |
| **Loisirs** | Voyages et week-ends (idées, réactions J'adore / J'en suis / Bof), restaurants, hôtels, budget des sorties, **programme de voyage sur carte** |
| **Chez nous** | Partage familial, **week-end à la maison**, jardin (récoltes, heures), reprise de la sauvegarde web, changer d'aimant |

**Widgets** (toucher un widget ouvre le bon onglet : `willys://cuisine`, `willys://calendrier`, `willys://boni`…) :
*À manger cette semaine* (avec bouton **Mangé**), *Les petits mots*, *Qui est où ce week-end*,
*Cette semaine*, *Le boni du foyer* (écran verrouillé), *Aujourd'hui* (date, agenda, météo, marché).

### Loisirs : restaurants, hôtels et budget

Dans l'onglet Loisirs (voyages et week-ends en haut, au choix) :

- **Restaurants** : fiche (adresse, carte Plans, téléphone, site ou réservation, menu avec les prix,
  avis clients), complétée chaque soir par Claude dans l'app web, ou à la main. **« On y est allés »** :
  date, addition et prix par personne, qui était là, photos du plat et de l'ambiance, impression de
  chacun ; puis **« Laisser un avis »** copie le texte et ouvre Google ou Tripadvisor.
- **Hôtels** : dates et nuits, prix, numéro et lien de réservation, options, **annulation gratuite**
  avec rappel au calendrier, recherche Booking avec les dates ; après le séjour, **note finale**
  (moyenne de la famille), prix payé, photos de la chambre et de l'ambiance.
- **Le budget** (visible seulement par le foyer) : total de l'année, restaurants et hôtels hors
  vacances, moyenne par mois, et une partie **Vacances** voyage par voyage (une sortie datée pendant un
  voyage ou un séjour à Fréjus du calendrier y est rangée automatiquement).

Code : `Shared/Loisirs.swift` (modèles et synchronisation iCloud) et `App/Views/LoisirsView.swift`.
L'import d'une sauvegarde de l'app web reprend aussi les restaurants, les sorties, les hôtels et leurs photos.

### Le week-end à la maison
Samedi 8 h, dimanche 4 h : les tâches se rangent dans l'ordre, se répartissent sur les créneaux et
chacune affiche sa date de fin. Pour une **peinture**, la durée est estimée d'après la surface (murs,
plafond), le nombre de couches, la sous-couche, la préparation, le nettoyage et le séchage entre couches.
Code : `Shared/TravauxWeekend.swift`, `App/Views/WeekendMaisonView.swift`.

### Programme de voyage sur carte
Chaque idée de voyage a un programme : étapes (visite, nature, repas, hébergement, transport, activité)
placées sur la carte, colorées par jour, avec distance à vol d'oiseau entre étapes et réactions ❤️.
Code : `Shared/Etapes.swift`, `App/Views/ProgrammeVoyageView.swift`.

### La vie de la maison : qui fait quoi, qui est là

- **« Ça bouge à la maison »** (accueil) : le fil de ce que fait chacun — « Loulou a rangé
  3 articles dans les armoires », « Julien propose un week-end : Ardennes ». Les gestes répétés
  d'une même personne en dix minutes sont regroupés sur une seule ligne. Toucher une ligne ouvre l'onglet.
- **« En ce moment »** : un point vert sur l'aimant de ceux qui ont l'app ouverte, et ce qu'ils
  regardent (« Manhattan regarde le calendrier »). Sur chaque onglet, un bandeau montre qui
  regarde la même chose que toi.
- **Notifications** : app fermée, une notification par geste (regroupée par onglet) ; app
  ouverte, une bannière glisse en haut de l'écran. Réglage dans *Chez nous › Partage familial*.

Code : `Shared/Activite.swift` (fil et présence), `App/Synchro/Alertes.swift` (bannière et notifications).

### Le look et les règles de design d'Apple

- **Polices de l'app web** : Bricolage Grotesque (titres), Figtree (texte) et Gochi Hand
  (écriture à la main), embarquées dans `Shared/Fonts` (licence libre OFL, texte joint).
- **Taille du texte** : tout suit le réglage *Taille du texte* d'iOS (Dynamic Type), y compris
  les polices de la famille.
- **Mode sombre**, couleur d'accent et fond d'écran au lancement définis dans le catalogue de couleurs.
- **Retours haptiques** discrets : l'aimant qui se colle quand on choisit quelqu'un, une
  confirmation quand on touche « Mangé » ou qu'on laisse un mot, une alerte légère quand on jette.
- **Animations** : post-it qui se collent, articles qui glissent hors du stock, compteur du boni
  qui défile, étapes Thermomix qui s'enchaînent. Toutes se coupent si *Réduire les animations*
  est activé dans Réglages › Accessibilité.
- **Accessibilité** : VoiceOver lit les aimants par prénom, les post-it (« Mot de Loulou : … »),
  les jours du calendrier et les réactions ; zones à toucher d'au moins 44 points.
- Écrans vides au format Apple (`ContentUnavailableView`), confirmation avant les actions
  importantes, actions de partage dans les menus.

## Reprendre les données de l'app web

1. Dans Les Willys (web) : *Calendrier › La maison › Sauvegarde › Télécharger*, ou le bouton
   **Données** dans *Le coffre des Willys*. On obtient `les-willys-sauvegarde-aaaa-mm-jj.json`.
2. Dans l'app : *Chez nous › Reprendre une sauvegarde de l'app web*, et choisir le fichier.
3. L'app affiche le nombre d'éléments repris par collection et le boni par foyer, pour vérifier les totaux.

Calendrier, idées, mots, réactions, stock, boni, foyers, recettes et photos deviennent des données
natives. Tout le reste (jardin, récoltes, restos, entretien, papiers, IBAN…) est gardé intact
et pourra recevoir son écran plus tard. Reprendre deux fois le même fichier ne crée pas de doublons.
Les sauvegardes ne doivent jamais être ajoutées à ce dépôt (le `.gitignore` les exclut).

## Le partage entre les huit membres (iCloud, sans service tiers)

Toute la famille a un iPhone : les données sont partagées par **iCloud**, gratuitement, sans
serveur ni abonnement. Elles vivent dans une « maison commune » (une zone iCloud nommée *Willys*)
qui appartient à Chouchou et qu'il partage avec les sept autres.

1. **Chouchou** ouvre l'app, choisit son aimant, importe la sauvegarde de l'app web
   (*Chez nous › Reprendre une sauvegarde*), puis touche **Chez nous › Inviter la famille**.
   La fenêtre d'Apple permet d'envoyer le lien par Messages, WhatsApp ou e-mail.
2. **Chaque membre** installe l'app, choisit son aimant et touche le lien reçu. C'est tout :
   l'app se remplit. Son iPad voit aussi la maison commune, sans nouvelle invitation.
3. Ensuite, tout changement part tout seul vers les autres (quelques secondes en général).
   Un « Mangé » touché dans un widget part à la prochaine ouverture de l'app.

En coulisses : chaque appareil garde une copie locale (SwiftData) lue par l'app et les widgets ;
`App/Synchro/SynchroFamille.swift` l'échange avec iCloud grâce à CKSyncEngine. Si deux personnes
changent la même chose au même moment, la dernière modification gagne. Les IBAN ne quittent jamais
l'appareil de celui qui les a importés.

## Compiler

**Sans Mac** : la CI GitHub compile et publie les captures d'écran (branche `captures-ios`).

**Sur le Mac** :
```sh
brew install xcodegen
cd LesWillys
xcodegen            # crée LesWillys.xcodeproj à partir de project.yml
open LesWillys.xcodeproj
```
Dans Xcode :
1. *Signing & Capabilities* : choisir l'équipe Apple Developer pour `LesWillys` et `WillysWidgets` (ou `DEVELOPMENT_TEAM` dans `project.yml`).
2. *CloudKit Console* : rien à créer à la main ; avant de distribuer à la famille, **Deploy Schema Changes**.
3. Vérifier l'App Group `group.be.willys.app` et le conteneur `iCloud.be.willys.app`.
4. Lancer sur l'iPhone.

## Organisation du code
```
project.yml              projet XcodeGen (app + extension widgets)
Shared/                  partagé entre l'app et les widgets (modèles, thème, synchro, week-end, étapes…)
App/                     l'app : LesWillysApp.swift (onglets, liens), Import/, Synchro/, Views/ (un fichier par écran)
Widgets/                 les widgets
```

## À faire
- Lecture des tickets par l'appareil photo (Vision, sur l'appareil).
- Menu « avec ce qu'on a » via l'API de Claude, si on garde cette fonction.
- Écrans natifs pour l'entretien, les pièces, le matériel, les papiers et les IBAN (données déjà importées, pas encore affichées).
- Icône de l'app : image 1024 × 1024 dans `App/Assets.xcassets/AppIcon.appiconset`.
- Lieu habituel de chaque foyer pour le widget « Qui est où » (Belgique par défaut).
- Programme de voyage : trajets par la route (aujourd'hui à vol d'oiseau) et présence dans l'app web.
