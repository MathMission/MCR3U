### mau3lesson04-gpimage03-fr: French label variant of gpimage03 (see
### gpimage03.gp for the full math description). Only the two baked-in
### English asymptote labels are translated; geometry unchanged.
set terminal pdfcairo size 3.96in,3.33in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau3lesson04-gpimage03-fr.pdf'
set xrange [-4:4]
set yrange [-4:4]
set xtics 1
set ytics 1
set xzeroaxis lc rgb 'gray30' lw 1.5
set yzeroaxis lc rgb 'gray30' lw 1.5
set grid lc rgb '#d8d8d8'
set arrow from -0.5,-4 to -0.5,4 nohead lc rgb 'blue' dashtype 2 lw 1.5 front
set arrow from -4,-1 to 4,-1 nohead lc rgb 'blue' dashtype 2 lw 1.5 front
set label "asymptote verticale" at -0.3,3.5 tc rgb 'blue' font ",6"
set label "asymptote horizontale" at -3.9,-0.6 tc rgb 'blue' font ",6"
unset key
g(x) = (abs(2*x+1) < 0.04) ? 1/0 : -1.0/(2*x+1) - 1
$gpts << EOD
-1.5 -0.5
-1 0
-0.75 1
-0.25 -3
0 -2
0.5 -1.5
EOD
plot g(x) with lines lw 2 lc rgb 'green', \
     $gpts using 1:2 with points pt 7 ps 1.2 lc rgb 'green'
