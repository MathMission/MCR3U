### mau6lesson05-gpimage03-blank: Example 1c given -- empty axes for the
### student to sketch Ferris wheel horizontal displacement, starting at
### the bottom. Solved curve is solutions-only (gpimage03.png, red).
set terminal pdfcairo size 3.96in,2.40in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6lesson05-gpimage03-blank.pdf'
set angles degrees
set xrange [0:360]
set yrange [-8:8]
set xtics 0,45,360 font ",7"
set ytics -8,2,8
set xzeroaxis lc rgb 'black'
set border 0
unset key

plot NaN notitle
