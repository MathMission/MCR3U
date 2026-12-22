### mau6worksheet04-gpimage04: Q6 given graph -- cosine curve, period
### 180, amplitude 4, no vertical shift (same curve = 4cos(2x)). Given
### (shared between blank and solutions), black.
set terminal pdfcairo size 3.96in,2.40in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet04-gpimage04.pdf'
set angles degrees
set xrange [0:360]
set yrange [-4:4]
set xtics ("90" 90,"180" 180,"270" 270,"360" 360) font ",8"
set ytics -4,2,4
set xzeroaxis lc rgb 'black'
set yzeroaxis lc rgb 'black'
set border 0
unset key
set samples 400

f(x) = 4*cos(2*x)

plot [0:360] f(x) with lines lc rgb '#1a3e8c' lw 2
