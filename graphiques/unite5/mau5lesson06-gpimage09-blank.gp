### mau5lesson06-gpimage09-blank: Example2 Case1 given -- empty black bordered box, matching
### the solution triangle's canvas size, for the student to sketch
### their own diagram in.
set terminal pdfcairo size 2.50in,1.98in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau5lesson06-gpimage09-blank.pdf'
set xrange [-0.3:4.0]
set yrange [-0.3:2.9]
set border 15 lw 1.3 lc rgb 'black'
unset xtics
unset ytics
unset key
plot NaN notitle
