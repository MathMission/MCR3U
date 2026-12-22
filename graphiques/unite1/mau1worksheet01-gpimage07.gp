### Q2c solved: x^2 + y^2 = 4 (solutions-only)
set terminal pdfcairo size 1.98in,1.98in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage07.pdf'
set xrange [-3:3]
set yrange [-3:3]
set size ratio -1
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
set parametric
set trange [0:2*pi]
unset key
plot 2*cos(t),2*sin(t) with lines lw 2 lc rgb '#C62828'
