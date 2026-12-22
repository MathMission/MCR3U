### Q4b GIVEN: y = |x|
set terminal pdfcairo size 2.71in,2.71in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage11.pdf'
set xrange [-5:5]
set yrange [-1:5]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
set label 1 "y = |x|" at 0.3,4.3 tc rgb 'dark-blue' font ",8"
unset key
f(x) = abs(x)
plot f(x) with lines lw 2 lc rgb 'dark-blue'
