### mau3worksheet02-gpimage02-blank: blank grid for y=(x-3)^2+1.
set terminal pdfcairo size 3.96in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau3worksheet02-gpimage02-blank.pdf'
set xrange [-1:7]
set yrange [-1:11]
set xtics 1
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot NaN notitle
