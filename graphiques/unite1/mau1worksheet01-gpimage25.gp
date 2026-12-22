### Q6f solved: y = sqrt(2x+1) (solutions-only)
set terminal pdfcairo size 2.50in,2.50in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage25.pdf'
set xrange [-1:5]
set yrange [-1:4]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
f(x) = (x >= -0.5) ? sqrt(2*x+1) : 1/0
plot f(x) with lines lw 2 lc rgb '#C62828'
