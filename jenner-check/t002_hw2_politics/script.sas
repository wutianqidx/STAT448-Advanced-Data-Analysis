data politics;
 length can_off $3 can_nam $90 can_off_sta $2 can_par_aff $3 can_status $10;
 infile cards dlm=',' dsd firstobs=2;
 input can_off $ can_nam $ can_off_sta $ can_par_aff $ can_status $ ind_con :dollar13.2 ;
 format can_status $1. ind_con dollar13.2 ;
 if can_par_aff not in ('DEM','REP') then party='OTH';
  else party=can_par_aff;
 if can_off_sta in ('CO','FL','IA','MI','MN','OH','NV','NH','NC','PA','VA','WI') then swingstate=1;
  else swingstate=0;
 if ind_con >= 1000000 then contributiongroup='high';
  else if 250000 <= ind_con < 1000000 then contributiongroup='mid';
   else if ind_con < 250000 then contributiongroup='low';
    else contributiongroup=' ';
   *format contributiongroup $6.;
drop can_par_aff;
cards;
can_off,can_nam,can_off_sta,can_par_aff,can_status,ind_con
H,Candidate 1,FL,DEM,I,375121.88
H,Candidate 2,CO,LIB,O,367203.32
S,Candidate 3,OH,LIB,I,916893.77
S,Candidate 4,NY,REP,C,216193.68
H,Candidate 5,CA,REP,O,2079074.21
H,Candidate 6,NY,REP,I,3288656.45
S,Candidate 7,IA,REP,O,3215770.66
H,Candidate 8,TX,REP,O,620622.39
S,Candidate 9,CA,REP,O,931044.53
H,Candidate 10,IA,DEM,I,706096.10
S,Candidate 11,PA,IND,I,625443.95
H,Candidate 12,PA,REP,O,756331.55
H,Candidate 13,FL,REP,O,32926.96
H,Candidate 14,IA,LIB,I,207867.46
H,Candidate 15,CA,DEM,C,99248.07
H,Candidate 16,CO,DEM,C,3807895.88
H,Candidate 17,WA,REP,C,29495.42
S,Candidate 18,FL,LIB,O,1925156.84
H,Candidate 19,NY,DEM,C,209738.07
S,Candidate 20,CO,DEM,I,1382609.39
S,Candidate 21,CA,LIB,I,1777289.27
H,Candidate 22,PA,IND,C,230979.99
H,Candidate 23,OH,DEM,C,159716.65
H,Candidate 24,OH,IND,O,1684609.66
S,Candidate 25,NY,DEM,I,805501.57
H,Candidate 26,PA,DEM,C,179229.33
H,Candidate 27,CO,REP,I,1929178.21
H,Candidate 28,MI,IND,O,2534504.03
H,Candidate 29,PA,REP,I,931256.08
H,Candidate 30,FL,LIB,I,464289.77
H,Candidate 31,NY,IND,C,3521835.06
S,Candidate 32,NY,DEM,C,3668625.72
H,Candidate 33,CO,DEM,C,942100.12
H,Candidate 34,CA,LIB,C,592786.04
S,Candidate 35,FL,DEM,O,37712.36
H,Candidate 36,WA,DEM,I,825136.83
S,Candidate 37,IA,REP,O,449017.45
S,Candidate 38,TX,REP,I,2789667.00
H,Candidate 39,WA,LIB,I,41108.41
H,Candidate 40,CO,DEM,O,1695098.93
S,Candidate 41,IA,REP,C,332932.00
S,Candidate 42,MI,LIB,O,440372.78
H,Candidate 43,CA,REP,O,674345.90
H,Candidate 44,NY,LIB,I,383514.12
S,Candidate 45,NY,DEM,O,599649.39
H,Candidate 46,MI,IND,O,389028.01
H,Candidate 47,OH,DEM,C,135186.12
H,Candidate 48,MI,REP,I,180482.00
H,Candidate 49,WA,DEM,O,147648.99
S,Candidate 50,TX,REP,I,132957.07
H,Candidate 51,PA,REP,O,737217.53
S,Candidate 52,TX,REP,I,3961260.70
H,Candidate 53,TX,REP,C,168498.50
H,Candidate 54,NY,REP,O,750001.36
S,Candidate 55,CA,DEM,O,27483.79
S,Candidate 56,IA,REP,I,126433.04
S,Candidate 57,CA,DEM,O,838922.33
H,Candidate 58,MI,LIB,O,3552823.26
H,Candidate 59,CO,DEM,C,588578.28
H,Candidate 60,NY,DEM,I,408150.30
;
run;

*(a);
proc sort data = politics;
 by descending ind_con;
run;

title 'Candidates swinging from other parties' ;
proc print data = politics;
 where swingstate = 1 and party = 'OTH';
run;

*(b);
title 'Bar plot of the contributions group among the political parties';
proc sgplot data = politics;
 vbar contributiongroup / group = party groupdisplay=cluster;
run;

*(c);
title 'Bar plot of the contributions group among the candidate’s status';
proc sgplot data = politics;
 vbar contributiongroup / group = can_status groupdisplay=cluster;
run;

*(d);
proc freq data = politics;
 tables swingstate*can_off / expected riskdiff;
run;

*(e);
proc freq data = politics;
 tables swingstate*can_off / expected or(cl=wald);
run;

*(f);
proc freq data = politics;
 tables swingstate*can_off / expected chisq;
run;

*(g);
proc freq data = politics;
 tables can_off*contributiongroup / expected chisq;
run;

*(h);
proc anova data = politics plots=none;
 class can_off;
 model ind_con = can_off;
 means can_off / hovtest welch;
run;
