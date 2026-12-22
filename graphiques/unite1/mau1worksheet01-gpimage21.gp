### Q6b solved: y = (x+1)^2 - 4 (solutions-only)
set terminal pdfcairo size 2.50in,2.50in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage21.pdf'
set xrange [-5:3]
set yrange [-5:4]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
f(x) = (x+1)**2 - 4
plot f(x) with lines lw 2 lc rgb '#C62828'
