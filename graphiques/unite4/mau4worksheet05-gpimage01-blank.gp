### mau4worksheet05-gpimage01-blank: Q2a empty grid, y=2^x-2 not yet
### plotted.
set terminal pdfcairo size 3.12in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau4worksheet05-gpimage01-blank.pdf'
set xrange [-4:3.3]
set yrange [-2.5:8.5]
set xtics 1
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot 1/0 notitle
