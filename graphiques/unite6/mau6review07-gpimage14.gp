### mau6review07-gpimage14: Q13 solved -- wind turbine blade height,
### h=24cos(x-180)+94, min 70 at x=0/360 (blade pointing down), max 118
### at x=180. Blank is axes only (gpimage14-blank.png, black); solved
### curve here is solutions-only, red.
set terminal pdfcairo size 4.38in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6review07-gpimage14.pdf'
set angles degrees
set xrange [0:360]
set yrange [60:130]
set xtics 0,30,360 font ",6"
set ytics 60,10,130
set border 3
unset key
set samples 400

f(x) = 24*cos(x-180)+94

plot [0:360] f(x) with lines lc rgb '#C62828' lw 2
