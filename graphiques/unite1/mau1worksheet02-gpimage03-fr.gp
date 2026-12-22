### mau1worksheet02-gpimage03-fr.gp: French label variant of mau1worksheet02-gpimage03.gp
### Q4c GIVEN mapping diagram: -4->6, 3->6, 1->6, 5->6 (function, constant range value).
set terminal pdfcairo size 2.92in,2.71in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet02-gpimage03-fr.pdf'
set xrange [0:4]
set yrange [0:5]
unset xtics
unset ytics
unset border
unset key
set object 1 ellipse at 1,2.5 size 1.1,4.6 fc rgb '#c9d6ec' fillstyle solid border lc rgb 'gray40'
set object 2 ellipse at 3,2.5 size 1.1,4.6 fc rgb '#c9d6ec' fillstyle solid border lc rgb 'gray40'
set label 1 "-4" at 1,4.1 front center
set label 2 "3" at 1,3.4 front center
set label 3 "1" at 1,2.7 front center
set label 4 "5" at 1,2.0 front center
set label 5 "6" at 3,2.7 front center
set label 6 "Domaine" at 1,0.6 center
set label 7 "Image" at 3,0.6 center
set arrow 1 from 1.35,4.1 to 2.65,2.7 lc rgb '#C62828' lw 1.2 front
set arrow 2 from 1.35,3.4 to 2.65,2.7 lc rgb '#C62828' lw 1.2 front
set arrow 3 from 1.35,2.7 to 2.65,2.7 lc rgb '#C62828' lw 1.2 front
set arrow 4 from 1.35,2.0 to 2.65,2.7 lc rgb '#C62828' lw 1.2 front
plot NaN notitle
