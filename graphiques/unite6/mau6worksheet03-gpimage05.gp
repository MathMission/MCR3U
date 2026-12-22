### mau6worksheet03-gpimage05: Q1e solved -- y=(1/2)sin(theta+45deg)-3.
### Blank is axes only (gpimage05-blank.png, black); solved curve here
### is solutions-only, red.
set terminal pdfcairo size 4.58in,2.50in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6worksheet03-gpimage05.pdf'
set angles degrees
set xrange [-450:540]
set yrange [-5:-1]
set xtics -450,90,540 font ",6"
set ytics -5,1,-1
set xzeroaxis lc rgb 'black'
set grid lc rgb '#d8d8d8'
set border 0
unset key
set samples 500

f(x) = 0.5*sin(x+45)-3

plot [-450:540] f(x) with lines lc rgb '#C62828' lw 2
