### mau1lesson03-gpimage04-fr: French variant -- "y-int" becomes
### "ord. orig." (ordonnée à l'origine, abbreviated to match label width).
set terminal pdfcairo size 3.12in,2.71in font "Atkinson Hyperlegible,11" fontscale 1.25 linewidth 1.5
set output 'mau1lesson03-gpimage04-fr.pdf'
set xrange [-0.5:8.5]
set yrange [-3:4]
unset xtics
unset ytics
unset border
set xzeroaxis lc rgb 'gray40' lw 1
set object 1 circle at 1,2.5 size 0.08 fc rgb 'forest-green' fillstyle solid front
set object 2 circle at 7,2.5 size 0.08 fc rgb 'forest-green' fillstyle solid front
set label 1 "(a, ord. orig.)" at 1,3.1 tc rgb 'forest-green' center front
set label 2 "(b, ord. orig.)" at 7,3.1 tc rgb 'forest-green' center front
set object 3 circle at 4,-2 size 0.08 fc rgb '#C62828' fillstyle solid front
set label 3 "((a+b)/2, f((a+b)/2))" at 4,-2.6 tc rgb '#C62828' center front
unset key
f(x) = 0.5*(x-4)**2 - 2
plot f(x) with lines lw 2 lc rgb '#C62828'
