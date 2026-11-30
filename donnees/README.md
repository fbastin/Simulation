# Données des travaux pratiques

## `tp2_journal_acces.csv` (TP 2, tâche 2.2)

Journal d'accès synthétique d'un service web : 2469 requêtes reçues le 10 mars 2026 entre 8 h et 20 h.

| Colonne | Contenu |
|---|---|
| `horodatage` | instant d'arrivée de la requête (ISO 8601, à la milliseconde) |
| `point_acces` | `/api/item` ou `/api/search` |
| `statut` | code HTTP : 200, ou 504 si le serveur a interrompu le traitement à son délai d'expiration |
| `duree_ms` | durée de traitement en millisecondes, arrondie à l'entier |

Lecture en Julia sans dépendance supplémentaire :

```julia
using Dates
lignes = split.(readlines("donnees/tp2_journal_acces.csv")[2:end], ",")
t      = DateTime.(getindex.(lignes, 1))
point  = getindex.(lignes, 2)
statut = parse.(Int, getindex.(lignes, 3))
duree  = parse.(Float64, getindex.(lignes, 4))
```
