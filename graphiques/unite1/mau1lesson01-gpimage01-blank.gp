### mau1lesson01-gpimage01-blank: blank grid for "graph y = x^2", no curve.
set terminal pdfcairo size 2.92in,2.92in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1lesson01-gpimage01-blank.pdf'
set xrange [-6.5:8.5]
set yrange [-4.5:8.5]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d0d0d0'
unset key
plot NaN notitle
