### mau4lesson04-gpimage04: quadrant-summary box, cell 1 -- a>0,b>1:
### increasing exponential schematic. Solutions-only (the summary box
### itself is empty in the blank doc).
set terminal pdfcairo size 1.67in,1.15in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau4lesson04-gpimage04.pdf'
set xrange [-2.5:2.5]
set yrange [-0.5:4]
unset xtics
unset ytics
unset border
set xzeroaxis lc rgb 'gray40' lw 1
set yzeroaxis lc rgb 'gray40' lw 1
set arrow from -2.5,0 to 2.5,0 nohead dashtype 2 lc rgb 'blue' lw 1
unset key
f(x) = 0.5*2**x
plot [-2.2:2] f(x) with lines lw 2 lc rgb '#C62828'
