### mau5review08-gpimage18: Q15 -- theta=120 deg (Q2), reference angle
### beta=60 deg, with S/A/T/C quadrant labels, for determining all six
### exact trig ratios. Solutions-only -- red.
set terminal pdfcairo size 2.50in,2.40in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5review08-gpimage18-fr.pdf'
set xrange [-1.5:1.5]
set yrange [-1.5:1.5]
set size square
unset border
unset xtics
unset ytics
unset key
set arrow from -1.3,0 to 1.3,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-1.3 to 0,1.3 nohead lc rgb 'black' lw 1.3
set label "90{/Symbol \260}" at 0.05,1.42 tc rgb '#C62828' font ",7" center
set label "180{/Symbol \260}" at -1.15,0.12 tc rgb '#C62828' font ",7" center
set label "270{/Symbol \260}" at 0.05,-1.42 tc rgb '#C62828' font ",7" center
set label "0{/Symbol \260}ou360{/Symbol \260}" at 1.02,-0.15 tc rgb '#C62828' font ",6" center
set label "S" at -0.85,0.85 tc rgb '#C62828' font ",11"
set label "A" at 0.85,0.85 tc rgb '#C62828' font ",11"
set label "T" at -0.85,-0.85 tc rgb '#C62828' font ",11"
set label "C" at 0.85,-0.85 tc rgb '#C62828' font ",11"

set arrow from 0,0 to -0.5,0.866 lc rgb '#C62828' lw 2
set arrow from -0.5,0.866 to -0.5,0 nohead dt 2 lc rgb '#C62828' lw 1.3
set label "{/Symbol q}=120{/Symbol \260}" at -0.75,0.45 tc rgb '#C62828' font ",7"
set label "{/Symbol b}=60{/Symbol \260}" at -0.42,0.14 tc rgb '#C62828' font ",7"

plot 1/0 notitle
