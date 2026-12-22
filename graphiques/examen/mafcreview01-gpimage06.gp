# Q3e: periodic wave, amplitude 5, midline 2 (max 7, min -3), period ~5
set terminal pdfcairo size 4.38in,3.96in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mafcreview01-gpimage06.pdf'
unset key
set xrange [-7:7]
set yrange [-5:9]
set xtics -6,2,6
set ytics -4,2,8
set xzeroaxis lw 1.5
set yzeroaxis lw 1.5
set samples 400
plot 2+5*cos(2*pi*x/5.2) with lines lw 2 lc rgb 'black'
