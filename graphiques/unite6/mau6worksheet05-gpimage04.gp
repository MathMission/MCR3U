### mau6worksheet05-gpimage04: Q3b solved -- clock hour-hand horizontal
### tip position (start at 3), y=12cos(x), over 72h (6 cycles). Blank is
### axes only (gpimage04-blank.png, black); solved curve here is
### solutions-only, red.
set terminal pdfcairo size 4.38in,2.40in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet05-gpimage04.pdf'
set angles degrees
set xrange [0:2160]
set yrange [-14:14]
set xtics 0,360,2160 font ",6"
set ytics -12,4,12
set xzeroaxis lc rgb 'black'
set border 0
unset key
set samples 600

f(x) = 12*cos(x)

plot [0:2160] f(x) with lines lc rgb '#C62828' lw 1.5
