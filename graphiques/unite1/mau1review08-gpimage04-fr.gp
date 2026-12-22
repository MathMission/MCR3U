### mau1review08-gpimage04-fr: French label variant of
### mau1review08-gpimage04 (GIVEN Q1d mapping diagram, shared between
### blank and solutions). Only the "Domain"/"Range" labels change to
### "Domaine"/"Image"; geometry/arrows identical.
set terminal pdfcairo size 3.12in,2.71in font "Atkinson Hyperlegible,10" fontscale 1.25 linewidth 1.5
set output 'mau1review08-gpimage04-fr.pdf'
set xrange [0:4]
set yrange [0:5]
unset xtics
unset ytics
unset border
unset key
set object 1 ellipse at 1,2.5 size 1.1,4.6 fc rgb '#c9d6ec' fillstyle solid border lc rgb 'gray40'
set object 2 ellipse at 3,2.5 size 1.1,4.6 fc rgb '#c9d6ec' fillstyle solid border lc rgb 'gray40'
set label 1 "-2" at 1,4.3 front center
set label 2 "3" at 1,3.3 front center
set label 3 "5" at 1,2.3 front center
set label 4 "11" at 1,1.3 front center
set label 5 "1" at 3,4.3 front center
set label 6 "2" at 3,3.3 front center
set label 7 "3" at 3,2.3 front center
set label 8 "7" at 3,1.3 front center
set label 9 "Domaine" at 1,0.3 center
set label 10 "Image" at 3,0.3 center
set arrow 1 from 1.35,4.3 to 2.65,4.3 lc rgb '#C62828' lw 1.2 front
set arrow 2 from 1.35,3.3 to 2.65,2.3 lc rgb '#C62828' lw 1.2 front
set arrow 3 from 1.35,3.3 to 2.65,1.3 lc rgb '#C62828' lw 1.2 front
set arrow 4 from 1.35,2.3 to 2.65,3.3 lc rgb '#C62828' lw 1.2 front
set arrow 5 from 1.35,1.3 to 2.65,1.3 lc rgb '#C62828' lw 1.2 front
plot NaN notitle
