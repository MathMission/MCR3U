# Q8: parent F(x) = sqrt(x) and h(x) = 1/2 sqrt(2x) - 3
set terminal pdfcairo size 5.83in,5.00in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mafcexamreview08-gpimage06.pdf'
unset key
set xrange [-1:11]
set yrange [-4.5:4.5]
set xtics 0,2,10
set ytics -4,2,4
set grid front lc rgb '#cccccc' lw 0.5
set xzeroaxis lw 1.5
set yzeroaxis lw 1.5
set samples 400
set label 'F(x)' at 8.0,3.3 font ",11" front
set label 'h(x)' at 8.0,-1.0 font ",11" front

plot (x<0)?1/0:sqrt(x) with lines lw 2 lc rgb 'black', \
     (x<0)?1/0:0.5*sqrt(2*x)-3 with lines lw 2 lc rgb 'black'
