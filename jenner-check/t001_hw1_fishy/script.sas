data fishy;
  infile cards dsd dlm=',' firstobs=2;
  input species $ weight length1 length3 height;
cards;
species,weight,length1,length3,height
Bream,400.7,24.5,29.2,10.62
Bream,826.6,35.2,41.9,15.26
Bream,768.7,34.0,40.4,14.71
Bream,462.0,26.3,31.3,11.41
Bream,597.3,29.9,35.6,12.97
Bream,570.1,29.2,34.8,12.67
Bream,694.4,32.3,38.4,13.99
Bream,785.7,34.3,40.9,14.88
Bream,381.1,23.9,28.5,10.36
Bream,350.4,22.9,27.3,9.93
Bream,818.4,35.0,41.7,15.18
Bream,560.3,29.0,34.5,12.56
Bream,767.7,33.9,40.4,14.7
Bream,338.4,22.5,26.8,9.76
Bream,567.7,29.2,34.7,12.65
Roach,197.4,22.2,24.9,6.66
Roach,119.5,17.3,19.4,5.19
Roach,239.2,24.5,27.4,7.34
Roach,230.7,24.0,26.9,7.2
Roach,93.7,15.3,17.2,4.59
Roach,93.1,15.3,17.1,4.58
Roach,166.7,20.4,22.9,6.12
Roach,238.0,24.4,27.4,7.32
Roach,141.6,18.8,21.1,5.64
Roach,117.9,17.2,19.3,5.15
Roach,147.8,19.2,21.6,5.77
Roach,93.5,15.3,17.2,4.59
Roach,118.6,17.2,19.3,5.17
Roach,150.2,19.4,21.7,5.81
Roach,159.3,20.0,22.4,5.99
;
run;

*(a);
proc sgscatter data=fishy;
  title "Scatterplot Matrix for fishy Data";
  matrix weight length1 length3 height;
run;

*(b);
proc corr data = fishy;
  title "Linear Correlation Analyses for fishy Data";
run;

proc corr data = fishy spearman;
  title "Nonlinear Correlation Analyses for fishy Data";
run;

*(c);
proc corr data = fishy nosimple;
  by species;
  title "Linear Correlation Analyses by group for fishy Data";
run;

proc corr data = fishy nosimple spearman;
  by species;
  title "Nonlinear Correlation Analyses by group for fishy Data";
run;

*(d);
proc sgplot data=fishy;
 title "Vertical Box Plot of Weight";
 vbox weight;
run;

*(e);
proc sgplot data=fishy;
  title "Vertical Box Plot of Weight by species";
  vbox weight / category=species;
run;

*(f); 
proc univariate data=fishy;
 var length1 weight;
 histogram;
 qqplot;
run;

*(g);
proc univariate data=fishy;
 var length3 height;
 by species;
 histogram;
 qqplot;
run;

*(h);
proc univariate data=fishy mu0=30 normaltest cibasic alpha=0.05;
 var length1;
 ods select TestsForLocation TestsForNormality BasicIntervals;
run;
proc ttest data = fishy h0=30;
  var length1;
  ods select ConfLimits TTests;
run;

*(i);
proc univariate data= fishy normaltest;
 var length3;
 by species;
 ods select TestsForLocation TestsForNormality BasicIntervals;
run;
proc ttest data=fishy;
class species;
var length3;
ods select TTests Equality ConfLimits;
run;

*(j);
data log_fishy;
 set fishy;
 lnweight = log(weight);
run;
proc univariate data= log_fishy normaltest;
 var lnweight;
 by species;
 ods select TestsForLocation TestsForNormality BasicIntervals;
run;
