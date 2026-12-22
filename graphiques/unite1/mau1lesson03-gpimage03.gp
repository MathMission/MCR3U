### mau1lesson03-gpimage03: Standard Form schematic, solved -- adds the
### vertex point in red.
set terminal pdfcairo size 3.12in,3.12in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mau1lesson03-gpimage03.pdf'
set xrange [-3:7]
set yrange [-1:7]
unset xtics
unset ytics
unset border
set xzeroaxis lc rgb 'gray40' lw 1
set yzeroaxis lc rgb 'gray40' lw 1
set arrow 1 from 2,-0.8 to 2,6.8 nohead dashtype 2 lc rgb 'black' lw 1.2
set label 1 "x = -b/2a" at 2,7 center
set object 1 circle at 0,5 size 0.08 fc rgb 'blue' fillstyle solid front
set label 2 "(0,c)" at -1.3,5 tc rgb 'blue' center front
set object 2 circle at 2,3.4 size 0.08 fc rgb '#C62828' fillstyle solid front
set label 3 "(-b/2a, f(-b/2a))" at 2,2.8 tc rgb '#C62828' center front
unset key
f(x) = 0.4*x**2 - 1.6*x + 5
plot [-1.5:5.5] f(x) with lines lw 2 lc rgb '#C62828'
