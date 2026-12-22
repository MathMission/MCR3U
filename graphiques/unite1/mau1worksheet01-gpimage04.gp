### Q1d GIVEN: generic sideways curve illustrating a non-function (fails VLT)
set terminal pdfcairo size 2.08in,2.08in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau1worksheet01-gpimage04.pdf'
set xrange [-1:5]
set yrange [-3:3]
unset xtics
unset ytics
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set border 15
set parametric
set trange [-3:3]
unset key
plot t**2/2,t with lines lw 2 lc rgb 'black'
