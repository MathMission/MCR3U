### mau3review06-gpimage04-blank: Q6a given -- a checkmark-shaped f(x)
### with vertex at the origin, one arm rising to (3,3), the other
### falling to (2,-1), for the student to sketch g(x)=-f(x) on.
set terminal pdfcairo size 2.71in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau3review06-gpimage04-blank.pdf'
set xrange [-4:4]
set yrange [-4:4]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
set label "f(x)" at 3.1,3 tc rgb 'gray50'
$fpts << EOD
3 3
0 0
2 -1
EOD
plot $fpts using 1:2 with linespoints lw 2 pt 7 ps 1 lc rgb 'gray50'
