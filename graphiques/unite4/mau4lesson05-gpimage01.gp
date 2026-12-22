### mau4lesson05-gpimage01: given schematic -- vertical translation family
### g(x)=b^x+c, c>0 shifts up (red), c=0 given (black), c<0 shifts down
### (teal). Identical in blank and solutions (reference diagram).
set terminal pdfcairo size 2.71in,2.29in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau4lesson05-gpimage01.pdf'
set xrange [-3:3]
set yrange [-3:9]
unset xtics
unset ytics
unset border
set xzeroaxis lc rgb 'gray40' lw 1
set yzeroaxis lc rgb 'gray40' lw 1
unset key
set label "c > 0" at -2.8,7.3 tc rgb '#C62828' font ",8" front
set label "c = 0" at 0.3,3.3 tc rgb 'black' font ",8" front
set label "c < 0" at -2.8,-1.8 tc rgb 'dark-cyan' font ",8" front
f(x) = 2**x
plot [-2.5:2.3] f(x)+3 with lines lw 2 lc rgb '#C62828', \
     [-2.5:2.3] f(x) with lines lw 2 lc rgb 'black', \
     [-2.5:2.3] f(x)-2 with lines lw 2 lc rgb 'dark-cyan'
