### mau5lesson03-gpimage09: Example4 solved -- 3cos(theta)+1=0, two
### solutions in [0,360): theta1=109.5 deg (Q2, red) and
### theta2=250.5 deg (Q3, green), both with reference angle beta=70.5.
### Blank is empty axis cross, so entirely solutions-only.
set terminal pdfcairo size 2.29in,2.29in font "Atkinson Hyperlegible,8" fontscale 1.25 linewidth 1.5
set output 'mau5lesson03-gpimage09-fr.pdf'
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
theta1 = 109.5*pi/180.0
theta2 = 250.5*pi/180.0
set arrow from 0,0 to cos(theta1),sin(theta1) lc rgb '#C62828' lw 2
set arrow from 0,0 to cos(theta2),sin(theta2) lc rgb 'green' lw 2
set label "{/Symbol q}_1=109.5{/Symbol \260}" at cos(theta1)-0.1,sin(theta1)+0.12 tc rgb '#C62828' font ",7" center
set label "{/Symbol b}=70.5{/Symbol \260}" at 0.42*cos(144.75*pi/180.0),0.42*sin(144.75*pi/180.0) tc rgb '#C62828' font ",6" center
set label "{/Symbol q}_2=250.5{/Symbol \260}" at cos(theta2)-0.12,sin(theta2)-0.12 tc rgb 'green' font ",7" center
set label "{/Symbol b}=70.5{/Symbol \260}" at 0.42*cos(215.25*pi/180.0),0.42*sin(215.25*pi/180.0) tc rgb 'green' font ",6" center
plot 1/0 notitle
