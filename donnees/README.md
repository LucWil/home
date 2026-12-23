# Données publiques

**Règle : que du public.** Jamais de champ `by`, `at`, ni rien de la famille (« ça me tente », calendrier…).

| Fichier | Lu par | Contenu | Alimenté par |
|---|---|---|---|
| `agenda.json` | app iPhone (Près de chez nous) | activités, marchés, bons plans, pharmacies de garde | recopie de la collection « agenda » de l'app web, par la recherche automatique |
| `voyages.json` | app iPhone | bonnes affaires voyage | recopie de « Veille voyages », chaque jour, par une tâche planifiée |

## Format de `voyages.json`
`{"maj", "offres": [ … ]}`, une offre contenant :
- identité : `id`, `type` (`releve` | `pepite` | `neige`), `titre`, `detail`, `format`
- dates et lieu : `depart`, `retour`, `personnes`
- prix : `prix`, `prixPers`, `baisse`, `depuisDebut`, `plusBas`
- qualité et météo : `etoiles`, `note`, `temp`, `pluie`
- suivi : `lien`, `photo`, `depuis`, `pourquoi`, `releve`, `score`
