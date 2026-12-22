### mau2lesson03-gpimage01-blank: blank grid for "graph of a rational
### expression", no curve.
set terminal pdfcairo size 3.96in,3.54in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mau2lesson03-gpimage01-blank.pdf'
set xrange [-2.5:4.5]
set yrange [-2.5:4.5]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d0d0d0'
unset key
plot NaN notitle
