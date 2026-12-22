### mau1lesson02-gpimage06-blank: blank grid for Example 3, h(t) = -3(t+1)^2+5.
set terminal pdfcairo size 3.75in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1lesson02-gpimage06-blank.pdf'
set xrange [-9.5:5.5]
set yrange [-9.5:5.5]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot NaN notitle
