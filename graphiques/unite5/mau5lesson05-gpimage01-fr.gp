### mau5lesson05-gpimage01: given right-triangle diagram (opposite/
### hypotenuse/adjacent labels), shared between blank and solutions.
set terminal pdfcairo size 3.12in,2.40in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau5lesson05-gpimage01-fr.pdf'
set xrange [-0.6:4.3]
set yrange [-0.5:3.3]
unset border
unset xtics
unset ytics
unset key
set arrow from 0,0 to 0,3 nohead lw 2 lc rgb 'black'
set arrow from 0,0 to 4,0 nohead lw 2 lc rgb 'black'
set arrow from 0,3 to 4,0 nohead lw 2 lc rgb 'black'
set arrow from 0,0.3 to 0.3,0.3 nohead lw 1.5 lc rgb 'black'
set arrow from 0.3,0.3 to 0.3,0 nohead lw 1.5 lc rgb 'black'
set label "opposé" at -0.45,1.5 center rotate by 90 tc rgb '#C62828'
set label "adjacent" at 2.0,-0.3 center tc rgb '#C62828'
set label "hypoténuse" at 2.3,1.9 center rotate by -37 tc rgb '#C62828'
set label "{/Symbol q}" at 3.3,0.3 tc rgb '#C62828'
plot 1/0 notitle
