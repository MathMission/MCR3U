### mau6worksheet02-gpimage02: Q2 solved -- y=cos(x), 0 to 360 degrees,
### key points at 0,90,180,270,360. Blank shows empty axes only
### (gpimage02-blank.png, black); solved curve here is solutions-only, red.
set terminal pdfcairo size 3.96in,2.19in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet02-gpimage02.pdf'
set angles degrees
set xrange [0:360]
set yrange [-2:2]
set xtics ("90" 90,"180" 180,"270" 270,"360" 360) font ",8"
set ytics -2,1,2
set xzeroaxis lc rgb 'black'
set yzeroaxis lc rgb 'black'
set grid lc rgb '#d8d8d8'
set border 0
unset key
set samples 300

set print $PTS
print "0 1"
print "90 0"
print "180 -1"
print "270 0"
print "360 1"
set print

plot cos(x) with lines lc rgb '#C62828' lw 2, \
     $PTS using 1:2 with points pt 7 ps 0.9 lc rgb '#C62828'
