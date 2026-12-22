### mau4lesson02-gpimage02-blank-fr: French label variant of
### gpimage02-blank -- DO IT NOW b) given -- empty grid.
set terminal pdfcairo size 3.96in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau4lesson02-gpimage02-blank-fr.pdf'
set xrange [-0.5:11]
set yrange [-80:1100]
set xtics 2
set ytics 200
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
set xlabel "années"
set ylabel "uranium (mg)"
plot 1/0 notitle
