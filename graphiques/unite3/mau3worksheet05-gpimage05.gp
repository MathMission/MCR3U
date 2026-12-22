### mau3worksheet05-gpimage05: Q6b solved -- f(x)=-5x+6 and its inverse
### f^-1(x)=(-x+6)/5, reflections of each other. The blank grid
### (gpimage05-blank) is empty, so both curves are solutions-only and
### drawn in red.
set terminal pdfcairo size 3.54in,3.54in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau3worksheet05-gpimage05.pdf'
set xrange [-9.5:9.5]
set yrange [-9.5:9.5]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
set label "f(x)" at 1.3,8.3 tc rgb '#C62828'
set label "f^{-1}(x)" at -8.8,2.3 tc rgb '#C62828'
f(x) = -5*x + 6
finv(x) = (-x+6)/5
plot f(x) lc rgb '#C62828' lw 2, finv(x) lc rgb '#C62828' lw 2
