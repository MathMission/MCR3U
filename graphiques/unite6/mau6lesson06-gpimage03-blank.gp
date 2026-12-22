### mau6lesson06-gpimage03-blank: Example 4a given -- empty axes for the
### student to sketch the wind turbine blade vertical displacement, one
### cycle. Solved curve is solutions-only (gpimage03.png, red).
set terminal pdfcairo size 4.38in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6lesson06-gpimage03-blank.pdf'
set angles degrees
set xrange [0:360]
set yrange [0:80]
set xtics 0,30,360 font ",6"
set ytics 0,10,80
set border 3
unset key

plot NaN notitle
