### mau6review07-gpimage13: Q11e solved -- smog index I=30sin[15(t-4)]+25,
### max 55, min -5, period 24h. Blank is axes only (gpimage13-blank.png,
### black); solved curve here is solutions-only, red. Alert line y=50
### dashed to show the >50 smog alert interval.
set terminal pdfcairo size 4.38in,2.71in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6review07-gpimage13-fr.pdf'
set angles degrees
set xrange [0:24]
set yrange [-5:60]
set xtics 0,2,24
set ytics 0,10,60
set xlabel "t (heures)"
set ylabel "I"
set border 3
unset key
set samples 400

f(x) = 30*sin(15*(x-4))+25

plot [0:24] f(x) with lines lc rgb '#C62828' lw 2, \
     50 with lines dashtype 2 lc rgb 'gray50' lw 1
