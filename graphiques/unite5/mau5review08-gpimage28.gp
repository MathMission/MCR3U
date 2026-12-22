### mau5review08-gpimage28: Q22 -- solver's own clean working diagram
### (same A/B/M/P points as the given diagram, mountain silhouette
### dropped) used for the two right-triangle tan computations.
### Solutions-only -- red.
set terminal pdfcairo size 2.50in,2.29in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5review08-gpimage28.pdf'
set xrange [-0.3:2.3]
set yrange [-0.3:2.7]
unset border
unset xtics
unset ytics
unset key

Ax=0.3; Ay=0.3
Bx=1.7; By=0.55
Mx=1.8; My=1.3
Px=1.8; Py=2.6

set arrow from Ax,Ay to Bx,By nohead lw 1.4 lc rgb '#C62828'
set arrow from Ax,Ay to Px,Py nohead lw 1.4 lc rgb '#C62828'
set arrow from Bx,By to Px,Py nohead lw 1.4 lc rgb '#C62828'
set arrow from Mx,My to Px,Py nohead lw 1.4 lc rgb '#C62828'
set arrow from Ax,Ay to Mx,My nohead dt 2 lc rgb '#C62828' lw 1.1

set object 1 rect from Mx-0.08,My to Mx,My+0.08 front fc rgb '#C62828' fillstyle empty border lc rgb '#C62828'
set object 2 rect from Ax,Ay to Ax+0.1,Ay+0.08 front fc rgb '#C62828' fillstyle empty border lc rgb '#C62828'

set label "A" at Ax-0.17,Ay-0.05 tc rgb '#C62828'
set label "B" at Bx-0.05,By-0.22 tc rgb '#C62828'
set label "M" at Mx+0.1,My-0.05 tc rgb '#C62828'
set label "P" at Px+0.08,Py+0.05 tc rgb '#C62828'
set label "11{/Symbol \260}" at Ax+0.05,Ay+0.3 tc rgb '#C62828' font ",7"
set label "81{/Symbol \260}" at Bx-0.07,By+0.22 tc rgb '#C62828' font ",7"
set label "175" at (Ax+Bx)/2-0.1,Ay-0.17 tc rgb '#C62828'
set label "x" at (Ax+Mx)/2-0.1,(Ay+My)/2+0.28 tc rgb '#C62828'
set label "y" at Mx+0.1,(My+Py)/2 tc rgb '#C62828'

plot NaN notitle
