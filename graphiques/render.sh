#!/bin/bash
# Génère le PDF de chaque graphique gnuplot (graphiques/uniteN/*.gp -> *.pdf), seulement si le .gp a changé.
command -v gnuplot >/dev/null || exit 0
cd "$(dirname "$0")"
for d in */; do (cd $d; for g in *.gp; do p=${g%.gp}.pdf; [ -f "$p" ] && ! [ "$g" -nt "$p" ] && continue; gnuplot "$g" 2>>../render.log || echo "ERREUR $d$g"; done); done
