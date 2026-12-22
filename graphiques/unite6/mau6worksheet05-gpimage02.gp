### mau6worksheet05-gpimage02: Q2a solved -- Millennium Wheel horizontal
### displacement starting at the bottom, y=67.5sin(x), 2 cycles. Blank
### is axes only (gpimage02-blank.png, black); solved curve here is
### solutions-only, red.
set terminal pdfcairo size 3.96in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet05-gpimage02.pdf'
set angles degrees
set xrange [0:720]
set yrange [-80:80]
set xtics 0,90,720 font ",6"
set ytics -60,20,60
set xzeroaxis lc rgb 'black'
set border 0
unset key
set samples 500

f(x) = 67.5*sin(x)

plot [0:720] f(x) with lines lc rgb '#C62828' lw 2
