### mau1lesson01-gpimage08-blank: blank -10..10 grid for Example 3b, no curve.
set terminal pdfcairo size 4.38in,4.38in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mau1lesson01-gpimage08-blank.pdf'
set xrange [-10.5:10.5]
set yrange [-10.5:10.5]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot NaN notitle
