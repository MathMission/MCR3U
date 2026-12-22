### mau5worksheet03-gpimage02-blank: given -- bare axis cross for the student to sketch on.
set terminal pdfcairo size 2.08in,2.08in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet03-gpimage02-blank.pdf'
set xrange [-5.5:5.5]
set yrange [-5.5:5.5]
unset border
unset xtics
unset ytics
unset key
set arrow from -5.225,0 to 5.225,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-5.225 to 0,5.225 nohead lc rgb 'black' lw 1.3
plot 1/0 notitle
