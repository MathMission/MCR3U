### mau6review07-gpimage13-blank: Q11e given -- empty axes for the
### student to graph I=30sin[15(t-4)]+25 (smog index). Solved curve is
### solutions-only (gpimage13.png, red).
set terminal pdfcairo size 4.38in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6review07-gpimage13-blank-fr.pdf'
set angles degrees
set xrange [0:24]
set yrange [-5:60]
set xtics 0,2,24
set ytics 0,10,60
set xlabel "t (heures)"
set ylabel "I"
set border 3
unset key

plot NaN notitle
