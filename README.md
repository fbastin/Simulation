# Cours de Simulation Stochastique et à Événements Discrets (Julia & `ConcurrentSim.jl`)

Ce dépôt contient le matériel pédagogique complet pour un cours universitaire de fin de baccalauréat (3e année, 3 crédits, 15 semaines) portant sur la **simulation stochastique et à événements discrets** en **Julia** avec la librairie orientée processus **`ConcurrentSim.jl`** (et `ResumableFunctions.jl`).

Le cours s'adresse à des étudiant·e·s de dernière année de baccalauréat en **informatique** : il met l'accent sur l'algorithmique, la conception logicielle, la performance, les tests et la reproductibilité. Le fil rouge est un service web en grappe (répartition de charge, expirations, pannes, tampons, mise à l'échelle automatique).

Conventions du matériel :
- les **démonstrations** sont regroupées dans une annexe à la fin de chaque chapitre des notes ; les diapositives n'en contiennent pas ;
- chaque chapitre, présentation et notebook se termine par du **matériel supplémentaire** : exemples d'autres domaines (finance, santé, logistique) et sujets optionnels, comme le quasi-Monte-Carlo en semaine 11, à couvrir si le temps le permet.

---

## Structure du dépôt

```text
.
├── Project.toml                 # Environnement Julia reproductible
├── Makefile                     # Compilation LaTeX (syllabus, notes, slides)
├── donnees/                     # Données des TP (journal d'accès du TP 2) et script générateur
├── plan_de_cours/
│   └── syllabus.tex             # Plan de cours officiel (LaTeX)
├── notes/
│   ├── main.tex                 # Document maître des notes de cours (livre complet)
│   ├── chap01_introduction_monte_carlo.tex
│   ├── chap02_sed_evenements_processus.tex
│   ├── chap03_concurrentsim_fondements.tex
│   ├── chap04_ressources_conteneurs_interruptions.tex
│   ├── chap05_generateurs_aleatoires.tex
│   ├── chap06_variables_processus_aleatoires.tex
│   ├── chap07_modelisation_entrees.tex
│   ├── chap08_architecture_logicielle_simulateur.tex
│   ├── chap09_verification_validation_metriques.tex
│   ├── chap10_analyse_sorties.tex
│   ├── chap11_reduction_variance_1.tex
│   ├── chap12_reduction_variance_2_crn.tex
│   ├── chap13_comparaison_plans_experiences.tex
│   ├── chap14_optimisation_simulation.tex
│   └── chap15_projet_synthese.tex
├── slides/
│   ├── preamble_beamer.tex      # Préambule Beamer partagé
│   ├── semaine01_slides.tex     # Présentations Beamer (Semaines 1 à 15)
│   └── ...
└── notebooks/
    ├── semaine01_monte_carlo_julia.ipynb
    ├── semaine02_sed_mm1_resumable.ipynb
    ├── semaine03_concurrentsim_processus.ipynb
    ├── semaine04_ressources_interruptions.ipynb
    ├── semaine05_rng_flux_aleatoires.ipynb
    ├── semaine06_variables_processus_poisson.ipynb
    ├── semaine07_input_modeling.ipynb
    ├── semaine08_architecture_simulateur.ipynb
    ├── semaine09_validation_moniteurs_little.ipynb
    ├── semaine10_analyse_sorties_batch_means.ipynb
    ├── semaine11_reduction_variance_antithetiques_controle.ipynb
    ├── semaine12_crn_importance_sampling.ipynb
    ├── semaine13_comparaison_rinott_experiences.ipynb
    └── semaine14_optimisation_simulation.ipynb
```

---

## Installation de l'environnement Julia

Depuis la racine du dépôt, lancez Julia pour instancier tous les paquets requis (`ConcurrentSim`, `ResumableFunctions`, `RandomDataStreams`, `SimCollectors`, `BenchmarkTools`, `Distributions`, `StatsBase`, `HypothesisTests`, `DataFrames`, `DataStructures`, `Plots`, `StatsPlots`, `IJulia`) :

```bash
julia --project=. -e 'using Pkg; Pkg.instantiate()'
```

Les générateurs aléatoires utilisent `RandomDataStreams.jl` (MRG32k3a, flux et sous-flux non chevauchants). Le fichier `Manifest.toml` n'est pas versionné ; pour figer exactement les versions d'une session, distribuez le `Manifest.toml` généré par `Pkg.instantiate()`.

Les collecteurs statistiques (à partir de la semaine 8) viennent de [`SimCollectors.jl`](https://github.com/fbastin/SimCollectors.jl), référencé par son URL dans la section `[sources]` de `Project.toml` (prise en compte à partir de Julia 1.11). Avec Julia 1.10, ajoutez-le d'abord à la main : `julia --project=. -e 'using Pkg; Pkg.add(url="https://github.com/fbastin/SimCollectors.jl")'`.

Pour ouvrir les notebooks Jupyter :

```bash
julia --project=. -e 'using IJulia; notebook(dir="notebooks")'
```

---

## Compilation des documents LaTeX

Avec une distribution LaTeX standard (`pdflatex` ou `latexmk`) :

```bash
# Compiler l'ensemble (syllabus + notes de cours + tous les slides)
make all

# Compiler uniquement le livre des notes de cours
make notes

# Compiler uniquement les présentations Beamer
make slides
```
