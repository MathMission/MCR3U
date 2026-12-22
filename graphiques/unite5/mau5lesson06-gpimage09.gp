### mau5lesson06-gpimage09: Example2 Case1 triangle -- A bottom-right
### (34 deg), C bottom-left (~44.3 deg), B top; side a=8 (B-C), side
### c=10 (A-B baseline). Solutions-only -- red.
set terminal pdfcairo size 2.50in,1.98in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau5lesson06-gpimage09.pdf'
set xrange [-0.3:4.0]
set yrange [-0.3:2.9]
unset border
unset xtics
unset ytics
unset key

Ax=0.5; Ay=0.5
Bx=3.083; By=0.5
Cx=3.5; Cy=2.524

set arrow from Ax,Ay to Bx,By nohead lw 1.5 lc rgb '#C62828'
set arrow from Bx,By to Cx,Cy nohead lw 1.5 lc rgb '#C62828'
set arrow from Cx,Cy to Ax,Ay nohead lw 1.5 lc rgb '#C62828'

set label "A" at Ax-0.12,Ay-0.12 tc rgb '#C62828'
set label "B" at Bx-0.05,By-0.22 tc rgb '#C62828'
set label "C" at Cx+0.1,Cy+0.1 tc rgb '#C62828'
set label "34{/Symbol \260}" at Ax-0.55,Ay+0.08 tc rgb '#C62828'
set label "44.3{/Symbol \260}" at Bx-0.15,By-0.4 tc rgb '#C62828'
set label "8" at (Bx+Cx)/2+0.12,(By+Cy)/2 tc rgb '#C62828'
set label "10" at (Ax+Bx)/2-0.1,(Ay+By)/2-0.2 tc rgb '#C62828'

plot NaN notitle
