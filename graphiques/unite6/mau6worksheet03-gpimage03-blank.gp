### mau6worksheet03-gpimage03-blank: Q1c given -- empty axes for the
### student to graph y=2sin[3(theta-180deg)]. Solved curve is
### solutions-only (gpimage03.png, red).
set terminal pdfcairo size 4.58in,2.50in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet03-gpimage03-blank.pdf'
set angles degrees
set xrange [-450:540]
set yrange [-3:3]
set xtics -450,90,540 font ",6"
set ytics -3,1,3
set xzeroaxis lc rgb 'black'
set grid lc rgb '#d8d8d8'
set border 0
unset key

plot NaN notitle
