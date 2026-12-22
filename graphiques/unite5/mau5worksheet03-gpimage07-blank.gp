### mau5worksheet03-gpimage07-blank: given -- bare axis cross for the student to sketch both solution angles on.
set terminal pdfcairo size 2.29in,2.29in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet03-gpimage07-blank.pdf'
set xrange [-2.0:2.0]
set yrange [-2.0:2.0]
set size square
unset border
unset xtics
unset ytics
unset key
set arrow from -1.4,0 to 1.4,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-1.4 to 0,1.4 nohead lc rgb 'black' lw 1.3
plot 1/0 notitle
