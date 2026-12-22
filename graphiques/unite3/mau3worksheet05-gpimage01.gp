### mau3worksheet05-gpimage01: Q1a solved -- same f(x) as the blank
### variant (black), plus its inverse (red, solutions-only, reflection
### in y=x -- a sideways parabola that fails the vertical line test).
set terminal pdfcairo size 3.33in,3.33in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau3worksheet05-gpimage01.pdf'
set xrange [-9:9]
set yrange [-9:9]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
set parametric
set trange [-4.5:2.5]
unset key
plot t, (t+1)**2-6 lc rgb 'black' lw 2, \
     (t+1)**2-6, t lc rgb '#C62828' lw 2
