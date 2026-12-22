### mau5review08-gpimage07: Q8 -- crane boom at minimum 45 deg
### inclination. Right angle bottom-right, 20m hypotenuse from
### bottom-left, y1 the solved vertical displacement. Solutions-only --
### red.
set terminal pdfcairo size 2.08in,1.98in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau5review08-gpimage07.pdf'
set xrange [-0.3:1.5]
set yrange [-0.3:1.6]
unset border
unset xtics
unset ytics
unset key

Ax=0.0; Ay=0.0
Bx=1.2; By=0.0
Cx=1.2; Cy=1.2

set arrow from Ax,Ay to Bx,By nohead lw 1.5 lc rgb '#C62828'
set arrow from Bx,By to Cx,Cy nohead lw 1.5 lc rgb '#C62828'
set arrow from Cx,Cy to Ax,Ay nohead lw 1.5 lc rgb '#C62828'

set object 1 rect from Bx-0.1,By to Bx,By+0.1 front fc rgb '#C62828' fillstyle empty border lc rgb '#C62828'

set label "45{/Symbol \260}" at Ax+0.15,Ay+0.1 tc rgb '#C62828'
set label "20m" at (Ax+Cx)/2-0.25,(Ay+Cy)/2+0.1 tc rgb '#C62828'
set label "y1" at Cx+0.1,(By+Cy)/2 tc rgb '#C62828'

plot NaN notitle
