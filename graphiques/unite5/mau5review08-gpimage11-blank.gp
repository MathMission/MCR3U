### mau5review08-gpimage11-blank: Q9c given -- empty axis cross with
### S/A/T/C quadrant labels, pre-drawn for the student. The reference
### triangle is solutions-only (gpimage11.png, red).
set terminal pdfcairo size 2.50in,2.40in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5review08-gpimage11-blank.pdf'
set xrange [-5.5:5.5]
set yrange [-5.5:5.5]
set size square
unset border
unset xtics
unset ytics
unset key

set arrow from -5,0 to 5,0 nohead lc rgb 'black' lw 1.1
set arrow from 0,-5 to 0,5 nohead lc rgb 'black' lw 1.1

set label "S" at -3.3,3.3 tc rgb 'black' font ",10"
set label "A" at 3.3,3.3 tc rgb 'black' font ",10"
set label "T" at -3.3,-3.3 tc rgb 'black' font ",10"
set label "C" at 3.3,-3.3 tc rgb 'black' font ",10"

plot NaN notitle
