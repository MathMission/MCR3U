### mau1lesson02-gpimage02-fr.gp: French label variant of mau1lesson02-gpimage02.gp
### mau1lesson02-gpimage02: GIVEN function-machine schematic (INPUT x ->
### FUNCTION f: -> OUTPUT f(x)), shared between blank and solutions.
set terminal pdfcairo size 2.71in,2.71in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1lesson02-gpimage02-fr.pdf'
set xrange [0:4]
set yrange [0:5]
unset xtics
unset ytics
unset border
unset key
set label 1 "ENTRÉE x" at 2,4.7 center
set arrow 1 from 2,4.5 to 2,3.6 lw 2
set object 1 rect from 0.8,2.2 to 3.2,3.6 fc rgb 'white' fillstyle solid border lc rgb 'black' lw 2 front
set label 2 "FONCTION f :" at 2,2.9 center front
set arrow 2 from 2,2.2 to 2,1.3 lw 2
set label 3 "SORTIE f(x)" at 2,1.0 center
plot NaN notitle
