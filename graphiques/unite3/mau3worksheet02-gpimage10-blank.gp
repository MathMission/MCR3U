### mau3worksheet02-gpimage10-blank: blank grid for g(x)=2(x+2)^2-3.
set terminal pdfcairo size 3.96in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau3worksheet02-gpimage10-blank.pdf'
set xrange [-4:0]
set yrange [-4:2]
set xtics 0.5
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot NaN notitle
