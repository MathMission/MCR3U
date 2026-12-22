### Q3a solved: points (-5,4), (-4,-1), (-2,1), (0,4), (1,3)
set terminal pdfcairo size 3.12in,3.12in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage08.pdf'
set xrange [-6:6]
set yrange [-6:6]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
$points << EOD
-5 4
-4 -1
-2 1
0 4
1 3
EOD
plot $points using 1:2 with points pt 7 ps 1.3 lc rgb '#C62828'
