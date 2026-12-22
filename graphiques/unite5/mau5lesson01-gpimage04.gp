### mau5lesson01-gpimage04: special triangle i) 45-45-90 solved -- same
### as blank plus side lengths 1,1,sqrt(2) (solutions-only, red).
set terminal pdfcairo size 3.12in,2.40in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau5lesson01-gpimage04.pdf'
set xrange [-0.3:4.3]
set yrange [-0.3:3.3]
unset border
unset xtics
unset ytics
unset key
set label "45{/Symbol \260}" at 0.4,2.6 center
set label "45{/Symbol \260}" at 3.3,0.3 center
set label "1" at -0.25,1.5 center tc rgb '#C62828'
set label "{/Symbol \326}2" at 1.9,2.0 center tc rgb '#C62828'
set label "1" at 2.0,-0.25 center tc rgb '#C62828'
set arrow from 0,0 to 0,3 nohead lw 2 lc rgb 'black'
set arrow from 0,0 to 4,0 nohead lw 2 lc rgb 'black'
set arrow from 0,3 to 4,0 nohead lw 2 lc rgb 'black'
set arrow from 0,0.3 to 0.3,0.3 nohead lw 1.5 lc rgb 'black'
set arrow from 0.3,0.3 to 0.3,0 nohead lw 1.5 lc rgb 'black'
plot 1/0 notitle
