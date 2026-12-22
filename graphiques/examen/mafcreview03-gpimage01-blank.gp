# Q1 blank: parent function f(x) = x^2 shown as the given; student graphs
# a) and b) themselves.
set terminal pdfcairo size 7.92in,5.42in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mafcreview03-gpimage01-blank.pdf'
unset key
set xrange [-10.5:10.5]
set yrange [-8.5:8.5]
set xtics -10,2,10
set ytics -8,2,8
set grid front lc rgb '#cccccc' lw 0.5
set xzeroaxis lw 1.5
set yzeroaxis lw 1.5
set samples 400

plot x**2 with lines lw 2 lc rgb 'black'
