### mau5worksheet01-gpimage04-fr: French variant -- hypoténuse/adjacent/
### opposé labels instead of English. Solutions-only, red. Shared with
### the blank doc's Answer-Key section.
set terminal pdfcairo size 2.71in,2.29in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet01-gpimage04-fr.pdf'
set xrange [-0.3:4.3]
set yrange [-0.3:3.3]
unset border
unset xtics
unset ytics
unset key
set label "45{/Symbol \260}" at 0.3,0.3 center tc rgb '#C62828'
set label "45{/Symbol \260}" at 2.7,2.6 center tc rgb '#C62828'
set label "hypoténuse" at 1.9,2.1 center tc rgb '#C62828'
set label "{/Symbol \326}2" at 1.5,1.7 center tc rgb '#C62828'
set label "adjacent" at 1.5,-0.25 center tc rgb '#C62828'
set label "1" at 1.5,-0.65 center tc rgb '#C62828'
set label "opposé" at 3.9,1.7 center tc rgb '#C62828'
set label "1" at 3.9,1.3 center tc rgb '#C62828'
set arrow from 0,0 to 3,0 nohead lw 2 lc rgb '#C62828'
set arrow from 0,0 to 3,3 nohead lw 2 lc rgb '#C62828'
set arrow from 3,0 to 3,3 nohead lw 2 lc rgb '#C62828'
set arrow from 2.7,0 to 2.7,0.3 nohead lw 1.5 lc rgb '#C62828'
set arrow from 2.7,0.3 to 3,0.3 nohead lw 1.5 lc rgb '#C62828'
plot 1/0 notitle
