### mau1lesson06-gpimage01: discriminant reference icon, b^2-4ac > 0
### (upward parabola crossing the x-axis twice). Used in both blank and
### solutions docs -- a plain reference icon, not an answer.
set terminal pdfcairo size 1.67in,1.46in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1lesson06-gpimage01.pdf'
set xrange [-2.2:2.2]
set yrange [-1.6:3.2]
unset xtics
unset ytics
unset border
set xzeroaxis lc rgb 'black' lw 1
set yzeroaxis lc rgb 'black' lw 1
set arrow 1 from -2.2,0 to 2.2,0 filled size 0.15,20 lc rgb 'black' lw 1
set arrow 2 from 0,-1.6 to 0,3.2 filled size 0.15,20 lc rgb 'black' lw 1
set label 1 "y" at 0.1,3.0
set label 2 "x" at 2.0,-0.3
set label 3 "0" at 0.15,-0.3
unset key
f(x) = x**2 - 1
plot [-1.75:1.75] f(x) with lines lw 2 lc rgb 'blue'
