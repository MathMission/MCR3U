# Q12 blank: empty grid, student graphs f(x) and its inverse themselves.
set terminal pdfcairo size 5.83in,5.42in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mafcexamreview08-gpimage08-blank.pdf'
unset key
set xrange [-4:21]
set yrange [-4:21]
set xtics -4,4,20
set ytics -4,4,20
set grid front lc rgb '#cccccc' lw 0.5
set xzeroaxis lw 1.5
set yzeroaxis lw 1.5

plot NaN notitle
