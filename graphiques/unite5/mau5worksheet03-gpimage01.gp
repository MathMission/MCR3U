### mau5worksheet03-gpimage01: solved -- point P(1,3) in standard position.
### Axis-cross lines shared with blank (black); everything else solutions-only (red).
set terminal pdfcairo size 2.08in,2.08in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet03-gpimage01.pdf'
set xrange [-4.5:4.5]
set yrange [-4.5:4.5]
unset border
unset xtics
unset ytics
unset key
set arrow from -4.2749999999999995,0 to 4.2749999999999995,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-4.2749999999999995 to 0,4.2749999999999995 nohead lc rgb 'black' lw 1.3
set label "S" at -4.05,4.05 tc rgb '#C62828' font ",10" center
set label "A" at 4.05,4.05 tc rgb '#C62828' font ",10" center
set label "T" at -4.05,-4.05 tc rgb '#C62828' font ",10" center
set label "C" at 4.05,-4.05 tc rgb '#C62828' font ",10" center
set object circle at 1,3 size 0.108 fc rgb '#C62828' fillstyle solid front
set label "(1,3)" at 1.3131,3.9392 tc rgb '#C62828' font ",7" center
set arrow from 1,3 to 1,0 nohead dashtype 2 lc rgb '#C62828' lw 1.2
set arrow from 1,0 to 0,0 nohead dashtype 2 lc rgb '#C62828' lw 1.2
set label "3" at 0.55,1.5 tc rgb '#C62828' font ",7"
set label "1" at 0.5,-0.54 tc rgb '#C62828' font ",7"
set label "{/Symbol q}" at 0.36,0.27 tc rgb '#C62828' font ",7"
set arrow from 0,0 to 1,3 lc rgb '#C62828' lw 2
plot 1/0 notitle
