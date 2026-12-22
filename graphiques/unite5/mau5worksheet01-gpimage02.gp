### mau5worksheet01-gpimage02: Answer to Q1 c) -- the same 30-60-90
### triangle redrawn with hyp/adj/opp labels relative to the 60 degree
### angle instead (adjacent/opposite swap from gpimage01). Pure student
### work -- solutions-only, red. Shared with the blank doc's Answer-Key
### section.
set terminal pdfcairo size 2.71in,2.19in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet01-gpimage02.pdf'
set xrange [-0.3:5.3]
set yrange [-0.3:3.3]
unset border
unset xtics
unset ytics
unset key
set label "30{/Symbol \260}" at 0.3,0.3 center tc rgb '#C62828'
set label "60{/Symbol \260}" at 3.3,2.6 center tc rgb '#C62828'
set label "hyp." at 1.6,2.1 center tc rgb '#C62828'
set label "2" at 2.3,1.6 center tc rgb '#C62828'
set label "opp." at 2.0,-0.25 center tc rgb '#C62828'
set label "{/Symbol \326}3" at 2.0,-0.65 center tc rgb '#C62828'
set label "adj." at 4.6,1.7 center tc rgb '#C62828'
set label "1" at 4.6,1.3 center tc rgb '#C62828'
set arrow from 0,0 to 4,0 nohead lw 2 lc rgb '#C62828'
set arrow from 0,0 to 4,3 nohead lw 2 lc rgb '#C62828'
set arrow from 4,0 to 4,3 nohead lw 2 lc rgb '#C62828'
set arrow from 3.7,0 to 3.7,0.3 nohead lw 1.5 lc rgb '#C62828'
set arrow from 3.7,0.3 to 4,0.3 nohead lw 1.5 lc rgb '#C62828'
plot 1/0 notitle
