### mau5lesson03-gpimage08: Example3 solved -- point P(5,11) in
### standard position, quadrant 1 (A), with dashed legs and the
### principal angle theta marked at the origin. Axis-cross lines are
### shared with the blank (black); everything else is solutions-only
### (red).
set terminal pdfcairo size 2.71in,2.50in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5lesson03-gpimage08.pdf'
set xrange [-7:13]
set yrange [-6:13]
unset border
unset xtics
unset ytics
unset key
set arrow from -6,0 to 12,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-5 to 0,12 nohead lc rgb 'black' lw 1.3
set label "S" at -4,9 tc rgb '#C62828' font ",10" center
set label "A" at 9,9 tc rgb '#C62828' font ",10" center
set label "T" at -4,-3 tc rgb '#C62828' font ",10" center
set label "C" at 9,-3 tc rgb '#C62828' font ",10" center
set object circle at 5,11 size 0.22 fc rgb '#C62828' fillstyle solid front
set label "(5,11)" at 5.0,12.0 tc rgb '#C62828' font ",7" center
set label "r" at 2.0,6.2 tc rgb '#C62828' font ",7"
set arrow from 5,11 to 5,0 nohead dashtype 2 lc rgb '#C62828' lw 1.2
set arrow from 5,0 to 0,0 nohead dashtype 2 lc rgb '#C62828' lw 1.2
set label "11" at 5.6,5.5 tc rgb '#C62828' font ",7"
set label "5" at 2.3,-1.0 tc rgb '#C62828' font ",7"
set label "{/Symbol q}" at 1.2,0.8 tc rgb '#C62828' font ",7"
set arrow from 0,0 to 5,11 lc rgb '#C62828' lw 2
plot 1/0 notitle
