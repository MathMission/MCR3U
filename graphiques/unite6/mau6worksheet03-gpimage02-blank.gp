### mau6worksheet03-gpimage02-blank: Q1b given -- empty axes for the
### student to graph y=sin[2(theta+30deg)]+3. Solved curve is
### solutions-only (gpimage02.png, red).
set terminal pdfcairo size 4.58in,2.50in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet03-gpimage02-blank.pdf'
set angles degrees
set xrange [-450:540]
set yrange [0:5]
set xtics -450,90,540 font ",6"
set ytics 0,1,5
set xzeroaxis lc rgb 'black'
set grid lc rgb '#d8d8d8'
set border 0
unset key

plot NaN notitle
