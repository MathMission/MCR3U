### mau6lesson05-gpimage06-blank: Example 4a given -- empty axes for the
### student to sketch Don's height above the ground during one full
### windmill rotation. Solved curve is solutions-only (gpimage06.png, red).
set terminal pdfcairo size 3.96in,2.40in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6lesson05-gpimage06-blank.pdf'
set angles degrees
set xrange [0:360]
set yrange [0:18]
set xtics 0,90,360
set ytics 0,2,18
set border 3
unset key

plot NaN notitle
