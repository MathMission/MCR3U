### mau4worksheet04-gpimage01: Q1a given -- graph of y=2(1/2)^x,
### shared between blank and solutions (student matches it to equation B).
set terminal pdfcairo size 2.50in,2.29in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau4worksheet04-gpimage01.pdf'
set xrange [-5:5]
set yrange [-8:9]
set xtics 2
set ytics 4
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
f(x) = (x >= -3.1) ? 2*0.5**x : 1/0
plot f(x) with lines lw 2 lc rgb 'black'
