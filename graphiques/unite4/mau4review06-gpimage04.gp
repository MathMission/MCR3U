### mau4review06-gpimage04: Q18b solved -- h(x)=-5(1/2)^x, increasing,
### asymptote y=0. Blank mini-grid is empty, so solutions-only (red).
set terminal pdfcairo size 2.29in,1.67in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau4review06-gpimage04.pdf'
set xrange [-2.5:4.5]
set yrange [-11:1]
unset xtics
unset ytics
unset border
set arrow from -2.5,0 to 4.5,0 nohead lc rgb 'gray40' lw 1
set arrow from 0,-11 to 0,1 nohead lc rgb 'gray40' lw 1
unset key
f(x) = -5*(0.5**x)
set label "-5" at -2.4,-5.8 tc rgb '#C62828' front
plot [-2.2:4.3] f(x) with lines lw 2 lc rgb '#C62828'
