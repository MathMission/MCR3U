### mau3review06-gpimage12-blank: Q8c given -- empty grid for the
### student to graph g(x)=-2/(x+0.5)+1 on (only g(x), not the parent
### f(x)=1/x, per the source's "only graph g(x)" note).
set terminal pdfcairo size 3.96in,3.96in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau3review06-gpimage12-blank.pdf'
set xrange [-9:9]
set yrange [-9:9]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
plot 1/0 notitle
