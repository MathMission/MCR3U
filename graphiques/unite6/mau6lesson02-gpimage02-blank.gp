### mau6lesson02-gpimage02-blank: Example 2 given -- empty axes, x in
### degrees from -360 to 360, for the student to plot y=cos(x). Solved
### curve is solutions-only (gpimage02.png, red).
set terminal pdfcairo size 4.38in,2.29in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6lesson02-gpimage02-blank.pdf'
set angles degrees
set xrange [-360:360]
set yrange [-1.5:1.5]
set xtics ("-360" -360,"-270" -270,"-180" -180,"-90" -90,"0" 0,"90" 90,"180" 180,"270" 270,"360" 360) font ",7"
set ytics -1.5,0.5,1.5
set xzeroaxis lc rgb 'black'
set yzeroaxis lc rgb 'black'
set grid lc rgb '#d8d8d8'
set border 0
unset key

plot NaN notitle
