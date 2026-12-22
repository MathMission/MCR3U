### mafcexamreview08-gpimage27
set terminal pdfcairo size 5.42in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mafcexamreview08-gpimage27.pdf'
unset key
set xrange [-20:740]
set yrange [25:55]
set xtics 0,90,720 font ',7'
set ytics 30,10,50 font ',8'
set grid front lc rgb '#cccccc' lw 0.5
set samples 500
plot 10*sin((x-90)*pi/180)+40 lc rgb '#C62828' lw 2 notitle
