### mau3lesson01-gpimage02-blank: blank grid for Radical base function,
### no curve/points -- student fills in table and sketch.
set terminal pdfcairo size 3.96in,3.12in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau3lesson01-gpimage02-blank.pdf'
set xrange [-1.5:10.5]
set yrange [-1.5:9.5]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot NaN notitle
