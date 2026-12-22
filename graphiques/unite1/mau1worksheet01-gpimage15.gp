### Q4f GIVEN: generic periodic wave, amplitude 1 (matches R: -1<=y<=1)
set terminal pdfcairo size 2.71in,2.71in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage15.pdf'
set xrange [-8:8]
set yrange [-2.2:2.2]
unset xtics
unset ytics
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set border 15
unset key
f(x) = cos(x)
plot f(x) with lines lw 2 lc rgb 'black'
