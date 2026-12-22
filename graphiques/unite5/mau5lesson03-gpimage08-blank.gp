### mau5lesson03-gpimage08-blank: Example3 given -- bare axis cross for
### the student to sketch the angle to point (5,11) on.
set terminal pdfcairo size 2.71in,2.50in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5lesson03-gpimage08-blank.pdf'
set xrange [-7:13]
set yrange [-6:13]
unset border
unset xtics
unset ytics
unset key
set arrow from -6,0 to 12,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-5 to 0,12 nohead lc rgb 'black' lw 1.3
plot 1/0 notitle
