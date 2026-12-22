# IFT 3245 — Simulation et modèles

Matériel pédagogique du cours **IFT 3245 Simulation et modèles** (Université de Montréal, DIRO, 1er cycle, 3 crédits), en **Julia** avec la librairie orientée processus **`ConcurrentSim.jl`** (et `ResumableFunctions.jl`).

Le contenu suit la [description officielle du cours](https://admission.umontreal.ca/cours-et-horaires/cours/IFT-3245/) :

| Élément de la description | Chapitres |
|---|---|
| Modèles de simulation | 1, 16 |
| Simulations continues et à événements discrets | 2 à 4 et 8 (événements discrets), 9 (continu et hybride) |
| Modélisation stochastique | 6, 7, 9 |
| Validation et réalisme | 10 |
| Analyse des résultats | 11, 14, 15 |
| Techniques de réduction de la variance | 12, 13 |
| Génération de valeurs pseudoaléatoires | 5, 6 |

Le matériel vise d'abord les étudiant·e·s de dernière année de baccalauréat en **informatique** : il met l'accent sur l'algorithmique, la conception logicielle, la performance, les tests et la reproductibilité. Le fil rouge est un service web en grappe : répartition de charge, expirations, pannes, tampons, échauffement et bridage des serveurs, mise à l'échelle automatique.

Conventions du matériel :
- les **démonstrations** sont regroupées dans une annexe à la fin de chaque chapitre des notes ; les diapositives n'en contiennent pas ;
- chaque chapitre, présentation et notebook se termine par du **matériel supplémentaire** : exemples d'autres domaines (finance, santé, logistique) et sujets optionnels, comme le quasi-Monte-Carlo au chapitre 12, à couvrir si le temps le permet ;
- les présentations utilisent la même mise en page que les autres cours de l'auteur (IFT 3515, SP_Introduction) : thème Beamer Singapore, format 16:9, page titre avec le logo de l'Université de Montréal (`imgs/udem.png`).

---

## Chapitres et calendrier (Hiver 2027)

Les notes, les présentations et les notebooks sont numérotés par **chapitre**. Le plan de cours (`plan_de_cours/syllabus.tex`) fait la correspondance avec les 14 semaines du trimestre : la semaine 1 ne compte que le jeudi, la semaine 8 est celle de l'examen intra.

| Sem. | Chapitre | Notes | Présentation | Notebook |
|---|---|---|---|---|
| 1 | 1. Introduction, Monte-Carlo | `chap01_introduction_monte_carlo` | `01_introduction_monte_carlo` | `01_monte_carlo_julia` |
| 2 | 2. Événements discrets : événements et processus | `chap02_sed_evenements_processus` | `02_sed_evenements_processus` | `02_sed_mm1_resumable` |
| 3 | 3. Simulation orientée processus : fondements | `chap03_concurrentsim_fondements` | `03_concurrentsim_fondements` | `03_concurrentsim_processus`, `03_tp_mini_noyau` |
| 4 | 4. Ressources, conteneurs, interruptions | `chap04_ressources_conteneurs_interruptions` | `04_ressources_conteneurs_interruptions` | `04_ressources_interruptions` |
| 5 | 5. Générateurs pseudoaléatoires | `chap05_generateurs_aleatoires` | `05_generateurs_aleatoires` | `05_rng_flux_aleatoires` |
| 6 | 6. Variables et processus aléatoires | `chap06_variables_processus_aleatoires` | `06_variables_processus_aleatoires` | `06_variables_processus_poisson` |
| 7 | 7. Modélisation des entrées | `chap07_modelisation_entrees` | `07_modelisation_entrees` | `07_input_modeling` |
| 8 | Intra ; 8. Architecture et performance | `chap08_architecture_logicielle_simulateur` | `08_architecture_logicielle_simulateur` | `08_architecture_simulateur` |
| 9 | 9. Simulation continue et hybride | `chap09_simulation_continue_hybride` | `09_simulation_continue_hybride` | `09_simulation_continue_hybride` |
| 10 | 10. Vérification, validation, réalisme | `chap10_verification_validation_metriques` | `10_verification_validation_metriques` | `10_validation_moniteurs_little` |
| 11 | 11. Analyse des sorties | `chap11_analyse_sorties` | `11_analyse_sorties` | `11_analyse_sorties_batch_means` |
| 12 | 12. Réduction de la variance (1) | `chap12_reduction_variance_1` | `12_reduction_variance_1` | `12_reduction_variance_antithetiques_controle` |
| 13 | 13. Réduction de la variance (2) | `chap13_reduction_variance_2_crn` | `13_reduction_variance_2_crn` | `13_crn_importance_sampling` |
| 14 | 14. Comparaison de systèmes ; 15. Optimisation (aperçu) ; 16. Synthèse | `chap14_…`, `chap15_…`, `chap16_projet_synthese` | `14_…`, `15_…`, `16_projet_synthese` | `14_comparaison_rinott_experiences`, `15_optimisation_simulation` |

---

## Structure du dépôt

```text
.
├── Project.toml            # Environnement Julia reproductible
├── Makefile                # Compilation LaTeX vers pdf/
├── donnees/                # Données des TP (journal d'accès du TP 2)
├── imgs/                   # Logo de l'Université de Montréal (page titre des présentations)
├── plan_de_cours/
│   └── syllabus.tex        # Plan de cours (Hiver 2027)
├── notes/
│   ├── main.tex            # Document maître des notes de cours (livre complet)
│   └── chapNN_*.tex        # Chapitres 1 à 16
├── slides/
│   ├── preamble_beamer.tex # Préambule Beamer partagé (thème Singapore)
│   └── NN_*.tex            # Présentations des chapitres 1 à 16
├── notebooks/
│   ├── NN_*.ipynb          # Notebooks Jupyter des chapitres 1 à 15
│   └── 03_tp_mini_noyau.ipynb  # TP en séance de la semaine 3 : mini-noyau orienté processus
└── pdf/                    # PDF compilés (versionnés : plan de cours, notes, présentations)
```

---

## Installation de l'environnement Julia

Installez Julia avec [`juliaup`](https://github.com/JuliaLang/juliaup), qui installe par défaut la dernière version stable. Le code du cours fonctionne à partir de Julia 1.10, la borne déclarée dans la section `[compat]` de `Project.toml`.

Depuis la racine du dépôt, lancez Julia pour instancier tous les paquets requis (`ConcurrentSim`, `ResumableFunctions`, `RandomDataStreams`, `SimCollectors`, `BenchmarkTools`, `Distributions`, `StatsBase`, `HypothesisTests`, `DataFrames`, `DataStructures`, `Plots`, `StatsPlots`, `IJulia`) :

```bash
julia --project=. -e 'using Pkg; Pkg.instantiate()'
```

Les générateurs aléatoires utilisent `RandomDataStreams.jl` (MRG32k3a, flux et sous-flux non chevauchants). Le fichier `Manifest.toml` n'est pas versionné ; pour figer exactement les versions d'une session, distribuez le `Manifest.toml` généré par `Pkg.instantiate()`.

Les collecteurs statistiques (à partir du chapitre 8) viennent de [`SimCollectors.jl`](https://github.com/fbastin/SimCollectors.jl), référencé par son URL dans la section `[sources]` de `Project.toml` (prise en compte à partir de Julia 1.11). Avec Julia 1.10, ajoutez-le d'abord à la main : `julia --project=. -e 'using Pkg; Pkg.add(url="https://github.com/fbastin/SimCollectors.jl")'`. Si votre configuration git réécrit les adresses `https://github.com/` en SSH (`url.<base>.insteadOf`), le clonage échoue avec « user cancelled credential request » : préfixez alors la commande par `JULIA_PKG_USE_CLI_GIT=true` pour que Julia passe par le `git` du système.

Le chapitre 9 (simulation continue) programme ses intégrateurs à la main et n'ajoute aucun paquet. `DifferentialEquations.jl` n'y apparaît qu'en matériel supplémentaire, hors de l'environnement.

Pour ouvrir les notebooks Jupyter :

```bash
julia --project=. -e 'using IJulia; notebook(dir="notebooks")'
```

---

## Compilation des documents LaTeX

Avec une distribution LaTeX standard (`pdflatex`), depuis la racine :

```bash
make all        # plan de cours, notes et les 16 présentations, dans pdf/
make notes      # pdf/notes_de_cours.pdf
make slides     # pdf/NN_*.pdf
make syllabus   # pdf/plan_de_cours.pdf
make clean      # fichiers intermédiaires
```

---

## Licence

- **Contenu** (notes, présentations, plan de cours, texte des notebooks, données) : [Creative Commons Attribution 4.0 International](LICENSE) (CC BY 4.0).
- **Code** (cellules de code des notebooks, extraits de code des notes et des présentations, `Makefile`, `Project.toml`) : [licence MIT](LICENSE-CODE).

Le logo de l'Université de Montréal (`imgs/udem.png`) n'est pas couvert par ces licences ; il appartient à l'Université.
