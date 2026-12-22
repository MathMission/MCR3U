### mau6worksheet01-gpimage05-blank: Q4a given -- empty axes for the
### student to sketch distance-vs-time of the people mover. Solved
### trapezoid wave is solutions-only (gpimage05.png, red).
set terminal pdfcairo size 4.38in,2.92in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet01-gpimage05-blank-fr.pdf'
set xrange [0:13]
set yrange [0:420]
set xtics 0,2,12
set ytics 0,100,400
set grid
set xlabel "Temps (min)"
set ylabel "Distance (m)"
set border 3
unset key

plot NaN notitle
