### mau4lesson05-gpimage06-blank: Example2 empty grid, g(x)=3^(2x-4)+1
### not yet plotted.
set terminal pdfcairo size 3.12in,3.33in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau4lesson05-gpimage06-blank.pdf'
set xrange [-1:4]
set yrange [-1:29]
set xtics 0.5
set ytics 4
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot 1/0 notitle
