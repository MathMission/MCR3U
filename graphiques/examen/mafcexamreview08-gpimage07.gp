# Q18: f(x) = 1/x shown, graph g(x) = f(x+2) - 1 using transformations
# g has vertical asymptote x=-2, horizontal asymptote y=-1
set terminal pdfcairo size 5.83in,5.00in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mafcexamreview08-gpimage07.pdf'
unset key
set xrange [-5.5:5.5]
set yrange [-5.5:5.5]
set xtics -5,1,5
set ytics -5,1,5
set grid front lc rgb '#cccccc' lw 0.5
set xzeroaxis lw 1.5
set yzeroaxis lw 1.5
set samples 400
set label 'f(x)' at 2.1,2.6 font ",11" front
set label 'g(x)' at -4.6,-0.4 font ",11" front
set arrow from -2,-5.5 to -2,5.5 nohead dt 2 lc rgb '#888888'
set arrow from -5.5,-1 to 5.5,-1 nohead dt 2 lc rgb '#888888'

plot (x<0.05&&x>-0.05)?1/0:1/x with lines lw 2 lc rgb 'black', \
     (x<-1.95&&x>-2.05)?1/0:1/(x+2)-1 with lines lw 2 lc rgb 'black'
