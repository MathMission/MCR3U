### mafcpractice09-gpimage13: Q36a -- same grid as the -blank variant,
### with h(theta)=-15cos(theta-20)+17 plotted over two full rotations
### (0 to 720 degrees). Solutions-only -- red.
set terminal pdfcairo size 4.79in,3.33in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mafcpractice09-gpimage13.pdf'
unset key
set xrange [-20:760]
set yrange [-2:34]
set xtics -20,40,760 rotate by -45 font ",6"
set ytics 0,2,34 font ",7"
set grid lc rgb '#cccccc' lw 0.5
set border lw 1.5
set samples 400
set label "h({/Symbol q})" at 600,28 tc rgb '#C62828' font ",9"
plot [0:720] -15*cos((x-20)*pi/180)+17 lc rgb '#C62828' lw 2 notitle
