### mau5worksheet02-gpimage02: Q1b solved -- terminal arm at 210{/Symbol \260} in standard position, reference angle 30{/Symbol \260}. Blank is empty axis cross.
set terminal pdfcairo size 2.29in,2.29in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet02-gpimage02.pdf'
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
set label "0{/Symbol \260}" at 1.15,0.15 tc rgb '#C62828' font ",6" center
set arrow from 0,0 to -0.7534,-0.4350 lc rgb '#C62828' lw 2
set label "{/Symbol q}=210{/Symbol \260}" at -1.0593,-0.5250 tc rgb '#C62828' font ",7" center
set label "{/Symbol b}=30{/Symbol \260}" at -0.4057,-0.1087 tc rgb '#C62828' font ",7" center
plot 1/0 notitle
