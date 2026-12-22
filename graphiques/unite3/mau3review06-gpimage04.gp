### mau3review06-gpimage04: Q6a solved -- given f(x) (gray) plus
### g(x)=-f(x) (black), a vertical reflection in the x-axis.
set terminal pdfcairo size 2.71in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau3review06-gpimage04.pdf'
set xrange [-4:4]
set yrange [-4:4]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
set label "f(x)" at 3.1,3 tc rgb 'gray50'
set label "g(x)" at 3.1,-3 tc rgb '#C62828'
$fpts << EOD
3 3
0 0
2 -1
EOD
$gpts << EOD
3 -3
0 0
2 1
EOD
plot $fpts using 1:2 with linespoints lw 2 pt 7 ps 1 lc rgb 'gray50', \
     $gpts using 1:2 with linespoints lw 2 pt 7 ps 1 lc rgb '#C62828'
