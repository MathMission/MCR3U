### mau5lesson03-gpimage07-blank: Example2 given -- bare axis cross for
### the student to sketch the angle to point (-7,19) on.
set terminal pdfcairo size 2.50in,2.71in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5lesson03-gpimage07-blank.pdf'
set xrange [-10:10]
set yrange [-5:21]
unset border
unset xtics
unset ytics
unset key
set arrow from -9,0 to 9,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-4 to 0,20 nohead lc rgb 'black' lw 1.3
plot 1/0 notitle
