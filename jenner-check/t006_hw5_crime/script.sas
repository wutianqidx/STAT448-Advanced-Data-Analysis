data crime2012;
 infile cards dsd firstobs=2;
 input agency $ state $ month agg_assault burglary car_theft larceny murder rape robbery;
 if month >= 12;
 drop month;
cards;
agency,state,month,agg_assault,burglary,car_theft,larceny,murder,rape,robbery
Agency1,IL,11,623,574,181,733,9,52,290
Agency1,IL,12,349,797,186,3082,10,47,219
Agency2,IN,11,210,550,357,1324,10,62,277
Agency2,IN,12,286,235,355,2710,5,17,97
Agency3,OH,11,247,774,261,1089,7,35,284
Agency3,OH,12,558,492,281,2291,9,78,47
Agency4,MI,11,255,226,166,520,6,29,44
Agency4,MI,12,275,229,80,1123,1,15,169
Agency5,WI,11,116,718,71,1528,11,58,130
Agency5,WI,12,315,446,112,3277,0,43,255
Agency6,MN,11,405,217,269,1883,5,49,107
Agency6,MN,12,354,459,161,1188,5,26,42
Agency7,IA,11,269,546,378,1172,0,21,223
Agency7,IA,12,324,375,247,3272,3,44,311
Agency8,MO,11,228,452,217,919,4,30,243
Agency8,MO,12,255,568,380,2749,4,50,120
Agency9,KS,11,236,459,260,892,0,28,37
Agency9,KS,12,79,450,67,1598,2,52,180
Agency10,NE,11,45,179,62,377,2,15,39
Agency10,NE,12,78,52,42,221,1,12,18
Agency11,CA,11,148,226,278,1706,10,53,221
Agency11,CA,12,163,691,88,2078,10,73,271
Agency12,TX,11,339,506,81,2177,8,31,184
Agency12,TX,12,245,256,229,572,7,59,86
Agency13,NY,11,201,1005,220,4140,7,105,68
Agency13,NY,12,202,968,393,2674,0,31,193
Agency14,FL,11,131,143,84,502,0,3,50
Agency14,FL,12,34,112,47,393,0,3,38
Agency15,PA,11,69,48,29,183,1,7,18
Agency15,PA,12,40,99,70,306,0,6,19
Agency16,GA,11,455,483,114,1273,4,37,132
Agency16,GA,12,552,473,263,2139,7,61,126
;
run;
proc contents data=crime2012;
run;
proc princomp data=crime2012 plots(ncomp=2)=score(ellipse) cov;
run;

*1;
proc princomp data=crime2012;
id state;
run;

*2;
proc princomp data=crime2012 plots(ncomp=2)=all;
id state;
run;

*3;
proc princomp data=crime2012 plots(ncomp=2)=score(ellipse);
id state;
run;

*4;
proc princomp data=crime2012 cov;
id state;
run;

*5;
proc princomp data=crime2012 plots(ncomp=2)=all cov;
id state;
run;

*6;
proc princomp data=crime2012 plots(ncomp=2)=score(ellipse) cov;
id state;
run;

*8;
proc cluster data = crime2012 method = average
ccc pseudo outtree = crime2012_tree plots = all PLOTS(MAXPOINTS=500);
var agg_assault--robbery;
copy state;
run;

*9;
proc tree data = crime2012_tree out = crime2012_tree1 n = 4;
copy agg_assault--robbery state;
run;

proc sort data = crime2012_tree1;
by cluster;
run;

proc print data=crime2012_tree1;
run;

proc means data = crime2012_tree1;
var agg_assault--robbery;
by cluster;
run;

*10;
proc cluster data = crime2012 method = average
ccc pseudo outtree = crime2012_tree2 plots = all std PLOTS(MAXPOINTS=500);
var agg_assault--robbery;
copy state;
run;

proc tree data = crime2012_tree2 out = crime2012_tree3 n = 4;
copy agg_assault--robbery state;
run;

proc sort data = crime2012_tree3;
by cluster;
run;

proc print data=crime2012_tree3;
run;

proc means data = crime2012_tree3;
var agg_assault--robbery;
by cluster;
run;
