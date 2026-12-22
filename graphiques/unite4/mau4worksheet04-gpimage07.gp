### mau4worksheet04-gpimage07: Q6a solved -- f(x)=(1/2)^x, decreasing,
### asymptote y=0.
set terminal pdfcairo size 2.71in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau4worksheet04-gpimage07.pdf'
set xrange [-4:4]
set yrange [-2:9]
set xtics 1
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
unset key
f(x) = (x >= -3.1) ? 0.5**x : 1/0
set arrow from -4,0 to 4,0 nohead dashtype 2 lc rgb 'blue' lw 1.5
plot f(x) with lines lw 2 lc rgb 'dark-green'
