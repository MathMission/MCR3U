# MCR3U — Fonctions, 11e année

Matériel de cours de Mme Bernatchez (séquence inspirée de Kyle Jensen, jensenmath.ca), à la marque « Mme Bernatchez ».

## Unités
1. Les fonctions
2. Les expressions rationnelles
3. Les transformations de fonctions
4. Les fonctions exponentielles
5. La trigonométrie
6. Les fonctions sinusoïdales
7. Les fonctions discrètes

`examen/` : révision d'examen (une par unité + une révision complète) et un examen blanc.

## Fichiers
- `uniteN/N.N_notes.tex`, `N.N_devoir.tex`, `N.R_revision.tex` : **une seule source** par document. La compilation donne la version élève (espaces à compléter) et la version enseignante (réponses en rouge).
- Les graphiques sont écrits en pgfplots directement dans chaque fichier `.tex` (`\begin{axis}`). Les éléments de solution sont entre `\ifenseignant ... \fi` : ils apparaissent en rouge seulement dans la version enseignante. Ils ont été traduits des scripts gnuplot de Jensen avec `outils/gp2tikz.py`.
- `outils/conv.py` : le script qui a converti les anciens documents (.rst du projet claudegrab) vers ce format.

## Compiler
`./build.sh unite1` → `pdf/unite1/` et `dist/MCR3U_Unite1.zip`. Sans argument : tout le cours, la révision d'examen (`dist/MCR3U_Revision_examen.zip`) et `dist/MCR3U_Cours_complet.zip`. Une action GitHub recompile les PDF à chaque modification.
