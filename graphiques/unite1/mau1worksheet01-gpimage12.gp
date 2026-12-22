### Q4c GIVEN: x = |y|
set terminal pdfcairo size 2.71in,2.71in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage12.pdf'
set xrange [-1:7]
set yrange [-5:5]
set xtics 2
set ytics 2
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
set label 1 "x = |y|" at 0.3,4.3 tc rgb 'dark-blue' font ",8"
set parametric
set trange [-5:5]
unset key
plot abs(t),t with lines lw 2 lc rgb 'dark-blue'
