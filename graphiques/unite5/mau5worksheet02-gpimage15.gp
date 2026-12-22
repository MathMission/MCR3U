### mau5worksheet02-gpimage15: Q2c solved -- unit circle, sin270 degrees
### at point (0,-1). Entirely solutions-only, red.
set terminal pdfcairo size 2.29in,2.29in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet02-gpimage15.pdf'
set xrange [-1.5:1.5]
set yrange [-1.5:1.5]
set size square
unset border
unset xtics
unset ytics
unset key
set arrow from -1.3,0 to 1.3,0 nohead lc rgb '#C62828' lw 1.3
set arrow from 0,-1.3 to 0,1.3 nohead lc rgb '#C62828' lw 1.3
set print $CIRCLE
do for [i=0:100] {
    t = 2*pi*i/100.0
    print sprintf("%f %f", cos(t), sin(t))
}
set print
set object circle at 0,-1 size 0.04 fc rgb '#C62828' fillstyle solid front
set label "(0,-1)" at 0.15,-1.0 tc rgb '#C62828' font ",7"
set label "270{/Symbol \260}" at 0.0,-1.25 tc rgb '#C62828' font ",7" center
plot $CIRCLE using 1:2 with lines lc rgb '#C62828' lw 1.5
