### mau6worksheet05-gpimage02-blank: Q2a given -- empty axes for the
### student to sketch Millennium Wheel horizontal displacement, starting
### at the bottom, 2 cycles. Solved curve is solutions-only
### (gpimage02.png, red).
set terminal pdfcairo size 3.96in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet05-gpimage02-blank.pdf'
set angles degrees
set xrange [0:720]
set yrange [-80:80]
set xtics 0,90,720 font ",6"
set ytics -60,20,60
set xzeroaxis lc rgb 'black'
set border 0
unset key

plot NaN notitle
