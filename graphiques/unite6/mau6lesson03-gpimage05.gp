### mau6lesson03-gpimage05: Example 3 solved -- y=sin[-4(x-60deg)]+2 via
### transformed key points. Blank is axes only (gpimage05-blank.png,
### black); solved curve here is solutions-only, red.
set terminal pdfcairo size 4.58in,2.40in font "Atkinson Hyperlegible,9" fontscale 1.25 linewidth 1.5
set output 'mau6lesson03-gpimage05.pdf'
set angles degrees
set xrange [-120:210]
set yrange [0:4]
set xtics -120,30,210 font ",7"
set ytics 0,1,4
set xzeroaxis lc rgb 'black'
set grid lc rgb '#d8d8d8'
set border 0
unset key
set samples 400

f(x) = sin(-4*(x-60))+2

set print $PTS
print "-30 2"
print "-7.5 1"
print "15 2"
print "37.5 3"
print "60 2"
set print

plot [-120:210] f(x) with lines lc rgb '#C62828' lw 2, \
     $PTS using 1:2 with points pt 7 ps 0.9 lc rgb '#C62828'
