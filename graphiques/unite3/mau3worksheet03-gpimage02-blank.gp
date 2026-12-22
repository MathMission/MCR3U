### mau3worksheet03-gpimage02-blank: blank grid matching gpimage02's range.
set terminal pdfcairo size 4.38in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau3worksheet03-gpimage02-blank.pdf'
set xrange [-10:10]
set yrange [-1:4]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot NaN notitle
