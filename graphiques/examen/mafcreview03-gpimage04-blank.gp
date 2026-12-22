# Q7 blank: parent f(x) = x^2 given/shown; student graphs g(x) themselves.
set terminal pdfcairo size 5.83in,5.00in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mafcreview03-gpimage04-blank.pdf'
unset key
set xrange [-6.5:8.5]
set yrange [-1:11]
set xtics -6,2,8
set ytics 0,2,10
set grid front lc rgb '#cccccc' lw 0.5
set xzeroaxis lw 1.5
set yzeroaxis lw 1.5
set samples 400
set label 'f(x)' at -4.2,9.5 font ",11" front

plot x**2 with lines lw 2 lc rgb 'black'
