### mau5worksheet03-gpimage10: solved -- two solutions theta1=127 deg (red) and
### theta2=233 deg (green), reference angle beta=53. Blank is
### empty axis cross, so entirely solutions-only.
set terminal pdfcairo size 2.29in,2.29in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5worksheet03-gpimage10-fr.pdf'
set xrange [-2.0:2.0]
set yrange [-2.0:2.0]
set size square
unset border
unset xtics
unset ytics
unset key
set arrow from -1.4,0 to 1.4,0 nohead lc rgb 'black' lw 1.3
set arrow from 0,-1.4 to 0,1.4 nohead lc rgb 'black' lw 1.3
set label "90{/Symbol \260}" at 0.05,1.55 tc rgb '#C62828' font ",7" center
set label "180{/Symbol \260}" at -1.25,0.12 tc rgb '#C62828' font ",7" center
set label "270{/Symbol \260}" at 0.05,-1.55 tc rgb '#C62828' font ",7" center
set label "0{/Symbol \260}ou360{/Symbol \260}" at 1.08,-0.15 tc rgb '#C62828' font ",6" center
set label "S" at -1.35,1.35 tc rgb '#C62828' font ",9" center
set label "A" at 1.35,1.35 tc rgb '#C62828' font ",9" center
set label "T" at -1.35,-1.35 tc rgb '#C62828' font ",9" center
set label "C" at 1.35,-1.35 tc rgb '#C62828' font ",9" center
theta1 = 127*pi/180.0
theta2 = 233*pi/180.0
set arrow from 0,0 to cos(theta1),sin(theta1) lc rgb '#C62828' lw 2
set arrow from 0,0 to cos(theta2),sin(theta2) lc rgb 'green' lw 2
set label "{/Symbol q}_1=127{/Symbol \260}" at -0.6740,0.8945 tc rgb '#C62828' font ",7" center
set label "{/Symbol b}=53{/Symbol \260}" at -0.3759,0.1874 tc rgb '#C62828' font ",6" center
set label "{/Symbol q}_2=233{/Symbol \260}" at -0.6740,-0.8945 tc rgb 'green' font ",7" center
set label "{/Symbol b}=53{/Symbol \260}" at -0.3759,-0.1874 tc rgb 'green' font ",6" center
plot 1/0 notitle
