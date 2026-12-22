### mau3worksheet02-gpimage09: g(x)=2(x+4)^2-3, solved -- curve plus key points.
set terminal pdfcairo size 3.96in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau3worksheet02-gpimage09.pdf'
set xrange [-8:0]
set yrange [-4:16]
set xtics 1
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
f(x) = 2*(x+4)**2-3
$pts << EOD
-7 15
-6 5
-5 -1
-4 -3
-3 -1
-2 5
-1 15
EOD
plot f(x) with lines lw 2 lc rgb '#C62828', \
     $pts using 1:2 with points pt 7 ps 1.2 lc rgb '#C62828'
