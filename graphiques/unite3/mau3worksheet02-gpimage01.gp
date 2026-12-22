### mau3worksheet02-gpimage01: y=-x^2+2, solved -- curve plus key points.
set terminal pdfcairo size 3.96in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau3worksheet02-gpimage01.pdf'
set xrange [-4.5:4.5]
set yrange [-8:3.5]
set xtics 1
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
f(x) = -(x**2)+2
$pts << EOD
-3 -7
-2 -2
-1 1
0 2
1 1
2 -2
3 -7
EOD
plot f(x) with lines lw 2 lc rgb '#C62828', \
     $pts using 1:2 with points pt 7 ps 1.2 lc rgb '#C62828'
