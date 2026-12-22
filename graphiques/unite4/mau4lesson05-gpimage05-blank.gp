### mau4lesson05-gpimage05-blank: Example1 empty grid, g(x)=2(2)^(0.5(x-1))
### not yet plotted.
set terminal pdfcairo size 3.12in,3.12in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau4lesson05-gpimage05-blank.pdf'
set xrange [-6:10]
set yrange [-2:18]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot 1/0 notitle
