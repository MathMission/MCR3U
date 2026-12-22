### mau1lesson01-gpimage09: Example 3c solved, y = sqrt(x-1) + 3
### (radical function), with the 4 table points marked.
set terminal pdfcairo size 4.38in,4.38in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mau1lesson01-gpimage09.pdf'
set xrange [-10.5:10.5]
set yrange [-10.5:10.5]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
f(x) = (x>=1) ? sqrt(x-1) + 3 : 1/0
$points << EOD
1 3
2 4
5 5
10 6
EOD
plot f(x) with lines lw 2 lc rgb '#C62828', \
     $points using 1:2 with points pt 7 ps 1.2 lc rgb '#C62828'
