### mau4lesson04-gpimage10: Example4c solved -- rough sketch of
### y=-2(4)^x, decreasing (reflected), asymptote y=0.
set terminal pdfcairo size 2.71in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau4lesson04-gpimage10.pdf'
set xrange [-5:5]
set yrange [-5:5]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
f(x) = (x <= 1.4) ? -2*4**x : 1/0
set arrow from -5,0 to 5,0 nohead dashtype 2 lc rgb '#C62828' lw 1.5
plot [-5:5] f(x) with lines lw 2 lc rgb 'blue'
