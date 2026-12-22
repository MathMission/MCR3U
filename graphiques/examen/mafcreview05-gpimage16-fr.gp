### mafcreview05-gpimage16: Q9b -- sin B=-4/5, third quadrant; legs 3,4, hyp 5. Solutions-only -- red.
set terminal pdfcairo size 2.29in,2.29in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mafcreview05-gpimage16-fr.pdf'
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
set label "S" at -1.2,1.2 tc rgb '#C62828' font ",9" center
set label "A" at 1.2,1.2 tc rgb '#C62828' font ",9" center
set label "T" at -1.2,-1.2 tc rgb '#C62828' font ",9" center
set label "C" at 1.2,-1.2 tc rgb '#C62828' font ",9" center
set arrow from 0,0 to -0.7800,-1.0400 lc rgb '#C62828' lw 2
set arrow from -0.7800,-1.0400 to -0.7800,0 nohead lc rgb '#C62828' lw 1 dt 2
set label "3" at -0.390,0.130 tc rgb '#C62828' font ",7" center
set label "4" at -0.930,-0.520 tc rgb '#C62828' font ",7" center
set label "5" at -0.525,-0.340 tc rgb '#C62828' font ",7" center
plot 1/0 notitle
