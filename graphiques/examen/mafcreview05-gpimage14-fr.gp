### mafcreview05-gpimage14: Q8b -- tan(theta)=-sqrt(3), two solutions theta=120 (red) and 300 (green). Solutions-only -- red/green.
set terminal pdfcairo size 2.29in,2.29in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mafcreview05-gpimage14-fr.pdf'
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
set arrow from 0,0 to -0.5000,0.8660 lc rgb '#C62828' lw 2
set label "120" at -0.575,0.996 tc rgb '#C62828' font ",7" center
set arrow from 0,0 to 0.5000,-0.8660 lc rgb 'green' lw 2
set label "300" at 0.575,-0.996 tc rgb 'green' font ",7" center
plot 1/0 notitle
