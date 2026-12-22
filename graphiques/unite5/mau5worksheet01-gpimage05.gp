### mau5worksheet01-gpimage05: Q7 solved -- stepladder word problem,
### 30-60-90 triangle, hypotenuse 5, unknown side x. Not present in
### blank at all (blank is pure word-problem text), so solutions-only
### -- drawn in red.
set terminal pdfcairo size 2.71in,2.29in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet01-gpimage05.pdf'
set xrange [-0.3:3.3]
set yrange [-0.3:3.3]
unset border
unset xtics
unset ytics
unset key
set label "30{/Symbol \260}" at 0.3,2.6 center tc rgb '#C62828'
set label "60{/Symbol \260}" at 0.3,0.3 center tc rgb '#C62828'
set label "5" at 0.9,1.5 center tc rgb '#C62828'
set label "x" at 2.1,1.5 center tc rgb '#C62828'
set arrow from 0,0 to 0,3 nohead lw 2 lc rgb '#C62828'
set arrow from 0,0 to 3,0 nohead lw 2 lc rgb '#C62828'
set arrow from 0,3 to 3,0 nohead lw 2 lc rgb '#C62828'
set arrow from 0,0.3 to 0.3,0.3 nohead lw 1.5 lc rgb '#C62828'
set arrow from 0.3,0.3 to 0.3,0 nohead lw 1.5 lc rgb '#C62828'
plot 1/0 notitle
