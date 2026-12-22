### mau3worksheet05-gpimage06-blank: Q7 given -- empty 10x10 grid for
### the student to graph f(x)=2(x-2)^2+1 on.
set terminal pdfcairo size 3.12in,3.12in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau3worksheet05-gpimage06-blank.pdf'
set xrange [-10.5:10.5]
set yrange [-10.5:10.5]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot 1/0 notitle
