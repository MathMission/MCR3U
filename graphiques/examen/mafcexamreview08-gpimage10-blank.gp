# Q31 blank: empty grid, student graphs f(x) and g(x) themselves.
set terminal pdfcairo size 5.83in,5.42in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mafcexamreview08-gpimage10-blank.pdf'
unset key
set xrange [-14.5:14.5]
set yrange [-14.5:14.5]
set xtics -14,2,14
set ytics -14,2,14
set grid front lc rgb '#cccccc' lw 0.5
set xzeroaxis lw 1.5
set yzeroaxis lw 1.5

plot NaN notitle
