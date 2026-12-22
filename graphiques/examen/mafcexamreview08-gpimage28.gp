# Q44: y = sin(x+60)+1, two cycles, vs parent y = sin(x)
set terminal pdfcairo size 6.46in,4.38in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mafcexamreview08-gpimage28.pdf'
unset key
set xrange [-100:400]
set yrange [-2.3:2.3]
set xtics -90,30,390 rotate by -45 font ',7'
set ytics -2,1,2
set grid front lc rgb '#cccccc' lw 0.5
set xzeroaxis lw 1.5
set samples 500
set label 'y=sin(x+60)+1' at 180,2.1 tc rgb '#C62828' font ',9' center
set label 'y=sin(x)' at 250,-1.6 tc rgb 'blue' font ',9' center
plot sin(x*pi/180) lc rgb 'blue' lw 2 notitle, \
     sin((x+60)*pi/180)+1 lc rgb '#C62828' lw 2 notitle
