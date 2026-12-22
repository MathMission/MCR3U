### mau5worksheet06-gpimage05-blank: Q3 Case1 given -- empty black bordered box, matching
### the solution triangle's canvas size, for the student to sketch
### their own diagram in.
set terminal pdfcairo size 3.02in,2.40in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet06-gpimage05-blank.pdf'
set xrange [-0.3:4.6]
set yrange [-0.3:2.6]
set border 15 lw 1.3 lc rgb 'black'
unset xtics
unset ytics
unset key
plot NaN notitle
