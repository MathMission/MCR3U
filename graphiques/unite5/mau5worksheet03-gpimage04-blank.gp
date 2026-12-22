### mau5worksheet03-gpimage04-blank: given -- bare axis cross for the student to sketch on.
set terminal pdfcairo size 2.08in,2.19in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet03-gpimage04-blank.pdf'
set xrange [-8:10]
set yrange [-12:5]
unset border
unset xtics
unset ytics
unset key
set arrow from -7.6,0 to 9.5,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-11.399999999999999 to 0,4.75 nohead lc rgb 'black' lw 1.3
plot 1/0 notitle
