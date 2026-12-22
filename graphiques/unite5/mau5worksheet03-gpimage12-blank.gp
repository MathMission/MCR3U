### mau5worksheet03-gpimage12-blank: given -- bare axis cross for the student to sketch on.
set terminal pdfcairo size 2.08in,2.19in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet03-gpimage12-blank.pdf'
set xrange [-16:20]
set yrange [-40:6]
unset border
unset xtics
unset ytics
unset key
set arrow from -15,0 to 19,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-38 to 0,5 nohead lc rgb 'black' lw 1.3
plot 1/0 notitle
