### Q5b GIVEN: scattered points, a function (distinct x-values)
set terminal pdfcairo size 1.88in,1.88in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage17.pdf'
set xrange [-5:5]
set yrange [-5:5]
unset xtics
unset ytics
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set border 15
unset key
$points << EOD
-3 2
0 1
2 -1
EOD
plot $points using 1:2 with points pt 7 ps 1.2 lc rgb 'black'
