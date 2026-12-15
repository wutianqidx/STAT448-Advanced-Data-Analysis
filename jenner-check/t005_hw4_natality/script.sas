data birth2007_1;
infile cards
       dsd firstobs=2 ;
input DBWT BWTR4 MRACEREC MAR SEX $ MAGER MAGER9 CIG_REC $ CIG_1 CIG_2  
      CIG_3 WTGAIN PRECARE_REC MEDUC BFACIL3 RDMETH_REC ATTEND APGAR5 APGAR5R DPLURAL;
cards;
DBWT,BWTR4,MRACEREC,MAR,SEX,MAGER,MAGER9,CIG_REC,CIG_1,CIG_2,CIG_3,WTGAIN,PRECARE_REC,MEDUC,BFACIL3,RDMETH_REC,ATTEND,APGAR5,APGAR5R,DPLURAL
3208,3,2,2,M,32,8,N,0,0,0,32,3,7,2,3,1,10,4,1
2616,3,2,1,M,35,8,Y,20,1,27,28,3,6,1,3,1,9,4,1
3381,3,2,2,M,42,7,N,0,0,0,37,3,7,2,4,1,8,3,1
2442,2,1,2,M,40,7,N,0,0,0,32,3,7,1,4,5,5,2,1
3291,3,1,1,F,20,6,N,0,0,0,13,4,6,1,4,4,10,4,1
3005,3,1,2,M,20,7,Y,5,8,23,26,3,7,2,3,3,5,2,1
2899,3,1,1,M,32,8,N,0,0,0,26,4,8,2,3,3,6,2,1
2845,3,1,1,F,23,7,Y,15,9,1,9,4,7,1,3,1,9,4,1
2484,2,1,1,M,24,8,Y,19,16,27,38,4,6,1,4,3,9,4,1
3766,3,1,1,M,44,8,Y,22,13,29,10,4,6,1,3,1,8,3,1
1711,2,2,1,M,34,7,N,0,0,0,16,3,6,1,4,1,7,3,1
3772,3,1,1,F,26,6,N,0,0,0,4,3,6,1,3,4,8,3,1
3558,3,1,1,M,29,8,N,0,0,0,23,3,6,2,4,4,10,4,1
3493,3,2,1,M,19,6,N,0,0,0,4,3,6,2,4,1,7,3,1
3583,3,2,1,F,41,8,Y,28,28,14,22,3,8,2,4,1,5,2,1
3474,3,1,1,F,37,6,Y,9,29,14,40,4,8,2,4,5,10,4,1
2501,3,1,1,F,44,8,Y,23,4,16,19,4,6,2,4,3,9,4,1
2657,3,1,1,F,39,8,N,0,0,0,48,4,6,2,4,4,10,4,1
3202,3,1,2,M,24,8,N,0,0,0,56,3,7,2,3,1,6,2,1
3396,3,2,1,F,26,6,N,0,0,0,30,4,8,2,4,5,6,2,1
;
run;
data birth2007_2;
infile cards 
       dsd firstobs=2 ;
input DBWT BWTR4 MRACEREC MAR SEX $ MAGER MAGER9 CIG_REC $ CIG_1 CIG_2  
      CIG_3 WTGAIN PRECARE_REC MEDUC BFACIL3 RDMETH_REC ATTEND APGAR5 APGAR5R DPLURAL;
cards;
DBWT,BWTR4,MRACEREC,MAR,SEX,MAGER,MAGER9,CIG_REC,CIG_1,CIG_2,CIG_3,WTGAIN,PRECARE_REC,MEDUC,BFACIL3,RDMETH_REC,ATTEND,APGAR5,APGAR5R,DPLURAL
2186,2,2,1,F,28,6,N,0,0,0,55,4,8,1,3,5,9,4,1
2337,2,2,1,F,32,6,Y,26,2,21,15,3,8,2,3,3,5,2,1
3833,3,1,2,M,24,7,Y,6,8,9,45,4,8,1,3,5,7,3,1
2999,3,2,1,F,41,7,Y,21,29,30,29,4,7,2,3,1,5,2,1
4575,3,1,1,F,41,8,N,0,0,0,15,4,8,1,4,1,9,4,1
1877,2,2,2,M,19,7,N,0,0,0,49,3,6,2,3,3,8,3,1
4346,3,2,1,M,35,7,N,0,0,0,9,3,7,2,3,4,8,3,1
3098,3,1,2,F,27,8,Y,18,17,9,19,3,7,1,3,5,9,4,1
3213,3,2,1,M,18,8,N,0,0,0,34,3,8,2,4,5,5,2,1
2156,2,2,2,F,26,6,N,0,0,0,8,4,6,1,4,1,8,3,1
3156,3,1,1,F,26,6,N,0,0,0,12,3,8,2,3,5,7,3,1
3033,3,2,1,M,41,8,Y,23,17,29,45,4,8,2,3,3,8,3,1
2267,2,1,1,F,45,8,Y,8,30,24,54,3,7,2,3,3,10,4,1
2869,3,1,1,F,42,6,Y,5,24,3,56,3,7,2,3,3,7,3,1
2546,3,1,1,F,30,8,N,0,0,0,12,3,6,2,3,1,5,2,1
2839,3,1,2,F,19,8,Y,4,7,6,12,3,8,1,3,5,6,2,1
2405,2,2,2,M,20,6,Y,20,12,1,29,3,6,2,4,4,10,4,1
3371,3,1,2,F,41,7,Y,4,17,26,38,3,8,2,3,4,5,2,1
3083,3,1,2,F,43,7,N,0,0,0,47,4,7,1,4,3,6,2,1
2566,3,2,1,M,41,6,N,0,0,0,19,4,8,1,3,4,5,2,1
;
run;
data birth2007_3;
infile cards 
       dsd firstobs=2 ;
input DBWT BWTR4 MRACEREC MAR SEX $ MAGER MAGER9 CIG_REC $ CIG_1 CIG_2  
      CIG_3 WTGAIN PRECARE_REC MEDUC BFACIL3 RDMETH_REC ATTEND APGAR5 APGAR5R DPLURAL;
cards;
DBWT,BWTR4,MRACEREC,MAR,SEX,MAGER,MAGER9,CIG_REC,CIG_1,CIG_2,CIG_3,WTGAIN,PRECARE_REC,MEDUC,BFACIL3,RDMETH_REC,ATTEND,APGAR5,APGAR5R,DPLURAL
2757,3,1,2,M,39,7,Y,13,17,16,42,3,7,1,3,1,10,4,1
3179,3,2,2,M,41,6,Y,25,7,21,25,3,7,2,4,4,8,3,1
2221,2,1,2,F,35,8,Y,13,30,6,40,3,7,1,4,5,8,3,1
3270,3,2,2,F,31,7,N,0,0,0,23,4,8,2,3,1,8,3,1
3118,3,1,1,F,42,6,N,0,0,0,26,3,8,2,3,3,10,4,1
2304,2,2,2,F,31,8,Y,2,17,4,48,3,6,1,3,5,10,4,1
2770,3,1,1,F,32,6,N,0,0,0,22,4,8,2,4,4,6,2,1
2891,3,2,1,F,42,8,Y,8,16,4,46,4,7,2,3,4,9,4,1
4534,3,1,1,F,42,6,Y,21,2,1,32,4,6,1,3,3,7,3,1
2916,3,1,1,F,35,7,Y,18,8,21,58,4,7,1,4,4,7,3,1
3963,3,1,1,F,33,8,Y,15,14,24,51,3,7,1,4,4,7,3,1
3758,3,2,1,M,35,8,N,0,0,0,41,4,7,1,3,5,9,4,1
2989,3,2,2,M,36,8,N,0,0,0,19,4,7,2,4,3,6,2,1
2870,3,2,2,F,25,7,Y,11,23,15,58,4,8,2,4,4,9,4,1
3168,3,1,1,F,25,7,N,0,0,0,23,3,8,2,4,3,9,4,1
2973,3,1,1,M,44,8,N,0,0,0,5,3,8,1,3,4,7,3,1
2004,2,1,2,M,18,8,Y,11,3,9,37,4,6,1,3,1,10,4,1
2768,3,1,2,F,41,8,Y,16,25,30,45,4,7,2,4,4,9,4,1
3035,3,2,2,F,39,6,Y,14,25,27,34,3,7,1,4,1,10,4,1
2862,3,1,1,M,34,7,N,0,0,0,26,3,8,2,3,4,6,2,1
;
run;
data birth2007_4;
infile cards 
       dsd firstobs=2 ;
input DBWT BWTR4 MRACEREC MAR SEX $ MAGER MAGER9 CIG_REC $ CIG_1 CIG_2  
      CIG_3 WTGAIN PRECARE_REC MEDUC BFACIL3 RDMETH_REC ATTEND APGAR5 APGAR5R DPLURAL;
cards;
DBWT,BWTR4,MRACEREC,MAR,SEX,MAGER,MAGER9,CIG_REC,CIG_1,CIG_2,CIG_3,WTGAIN,PRECARE_REC,MEDUC,BFACIL3,RDMETH_REC,ATTEND,APGAR5,APGAR5R,DPLURAL
3173,3,2,2,M,24,7,N,0,0,0,17,4,8,1,3,1,10,4,1
2907,3,2,1,F,42,7,Y,11,4,7,58,3,8,1,4,3,6,2,1
4245,3,2,2,F,32,6,N,0,0,0,11,4,7,1,4,3,7,3,1
2285,2,1,1,F,30,6,N,0,0,0,51,3,8,1,3,5,9,4,1
3426,3,2,1,F,29,7,N,0,0,0,38,3,8,2,3,3,6,2,1
2622,3,1,1,F,36,6,Y,27,5,3,52,3,7,2,3,4,7,3,1
2631,3,1,2,M,18,6,N,0,0,0,58,4,8,2,3,4,6,2,1
2067,2,1,2,M,28,7,N,0,0,0,35,4,6,1,3,5,8,3,1
3621,3,2,1,F,39,7,N,0,0,0,0,3,7,1,3,3,6,2,1
2175,2,2,2,M,27,8,N,0,0,0,21,4,6,1,4,1,9,4,1
2500,3,2,2,M,28,7,N,0,0,0,46,3,8,1,3,3,5,2,1
2554,3,1,2,M,23,6,N,0,0,0,53,3,6,1,3,1,9,4,1
3610,3,2,1,F,31,7,Y,21,7,25,58,4,7,2,3,5,6,2,1
1767,2,1,2,F,37,8,Y,9,11,7,42,4,6,2,3,4,7,3,1
3245,3,1,1,M,43,7,Y,12,20,17,16,3,8,1,3,3,9,4,1
1703,2,1,1,F,42,6,N,0,0,0,30,4,6,2,4,5,10,4,1
2359,2,1,1,F,21,7,Y,18,30,9,57,3,6,1,4,4,6,2,1
2755,3,1,2,M,25,8,Y,15,2,13,11,4,8,2,3,3,6,2,1
2778,3,1,2,F,24,7,N,0,0,0,9,3,7,1,4,1,6,2,1
2893,3,2,1,F,38,6,Y,16,12,14,31,4,7,2,4,5,9,4,1
;
run;
data birth2007_5;
infile cards 
       dsd firstobs=2 ;
input DBWT BWTR4 MRACEREC MAR SEX $ MAGER MAGER9 CIG_REC $ CIG_1 CIG_2  
      CIG_3 WTGAIN PRECARE_REC MEDUC BFACIL3 RDMETH_REC ATTEND APGAR5 APGAR5R DPLURAL;
cards;
DBWT,BWTR4,MRACEREC,MAR,SEX,MAGER,MAGER9,CIG_REC,CIG_1,CIG_2,CIG_3,WTGAIN,PRECARE_REC,MEDUC,BFACIL3,RDMETH_REC,ATTEND,APGAR5,APGAR5R,DPLURAL
2276,2,2,1,F,21,8,Y,11,30,2,33,4,8,2,4,1,7,3,1
3012,3,1,2,F,25,6,N,0,0,0,32,3,8,1,4,5,5,2,1
3106,3,2,2,M,25,6,N,0,0,0,36,3,6,1,3,5,9,4,1
2517,3,2,1,M,18,7,N,0,0,0,1,4,7,2,3,4,6,2,1
4463,3,1,1,F,40,8,N,0,0,0,19,3,7,1,3,4,7,3,1
3370,3,1,1,M,45,8,N,0,0,0,20,3,8,1,3,3,8,3,1
3634,3,2,1,M,19,8,N,0,0,0,46,4,8,2,4,1,8,3,1
1589,2,1,2,F,23,6,Y,9,6,24,45,4,7,1,3,4,6,2,1
2769,3,2,1,M,23,8,Y,15,30,17,8,3,8,2,4,5,5,2,1
2882,3,1,1,M,43,8,Y,8,6,9,18,3,6,1,4,5,10,4,1
2221,2,1,1,F,18,7,N,0,0,0,4,3,8,2,3,3,7,3,1
2777,3,1,2,F,21,8,N,0,0,0,42,3,7,2,3,5,9,4,1
1829,2,1,1,M,26,6,N,0,0,0,36,4,7,2,4,1,6,2,1
3527,3,1,1,F,20,6,Y,2,10,14,39,4,8,2,3,3,5,2,1
2653,3,1,1,F,30,7,N,0,0,0,31,4,7,2,3,1,5,2,1
1958,2,1,1,M,22,7,N,0,0,0,47,3,6,2,3,1,9,4,1
4544,3,2,2,M,30,8,Y,10,9,4,27,4,7,1,3,4,9,4,1
2416,2,1,1,M,27,7,N,0,0,0,10,4,8,1,4,5,9,4,1
3594,3,2,2,F,44,6,Y,6,26,18,50,3,7,1,4,4,6,2,1
3306,3,1,2,F,33,7,N,0,0,0,55,4,6,1,4,4,6,2,1
;
run;
data birth2007;
 set birth2007_1 birth2007_2 birth2007_3 birth2007_4 birth2007_5;
 BWTRC=BWTR4;
 MAGERC=MAGER9-1;
 if BFACIL3=1 then BFACIL=1;
  else if BFACIL3=2 then BFACIL=0;
 if MRACEREC=1 then MRACE=0;
  else MRACE=1;
 if MAR=1 then MARR=0;
  else if MAR=2 then MARR=1;
 if ATTEND in (1,2) then ATTENDC=1;
  else if ATTEND=3 then ATTENDC=2;
   else if ATTEND=4 then ATTENDC=3;
    else if ATTEND=5 then ATTENDC=4;
 where DBWT < 9999 and BWTR4 <4 and MAGER between 18 and 45 and CIG_REC ^='U' and 
       CIG_1 <99 and CIG_2 <99 and CIG_3 <99 and WTGAIN < 99 and 
       PRECARE_REC <5 and MEDUC <9 and BFACIL3 < 3 and RDMETH_REC < 5 and
       APGAR5 < 11 and DPLURAL=1;
 if 1<=ATTENDC<=4;
 drop BFACIL3 MRACEREC MAR BWTR4 ATTEND MAGER9;
run;
proc contents data=birth2007;
run;

*1;
proc freq data = birth2007;
table BWTRC*APGAR5R;
run;


*2;
proc freq data = birth2007;
table BWTRC*MAGERC;
run;

*3;
data birth2007_1;
set birth2007;
if DBWT <2500 then DBWTB=1;
else if DBWT>=2500 then DBWTB=0;
run;

proc logistic data = birth2007_1 ;
 class MRACE(param=ref ref='1') MARR(param=ref ref='1') RDMETH_REC(param=ref ref='4')
 		MAGERC(param=ref ref='7')  PRECARE_REC(param=ref ref='4') MEDUC(param=ref ref='8');
 model DBWTB(ref = '0') = MRACE MARR WTGAIN RDMETH_REC MAGERC PRECARE_REC MEDUC;
run;


*4;
proc logistic data = birth2007_1 ;
 class MRACE(param=ref ref='1') MARR(param=ref ref='1') RDMETH_REC(param=ref ref='4')
 		MAGERC(param=ref ref='7')  PRECARE_REC(param=ref ref='4') MEDUC(param=ref ref='8');
 model DBWTB(ref = '0') = MRACE MARR WTGAIN RDMETH_REC MAGERC PRECARE_REC MEDUC
 /selection = stepwise sle=0.05 sls=0.05 ;
 output out=birth2007_cbar CBAR = CBAR;
run;

proc print data = birth2007_cbar;
where CBAR>0.5;
run;

*5;
proc logistic data = birth2007_1 ;
 class MRACE(param=ref ref='1') MARR(param=ref ref='1') RDMETH_REC(param=ref ref='4')
 		MAGERC(param=ref ref='7')  PRECARE_REC(param=ref ref='4') MEDUC(param=ref ref='8');
 model DBWTB(ref = '0') = MRACE MARR WTGAIN RDMETH_REC MAGERC PRECARE_REC MEDUC/lackfit rsquare ;
run;

*6;
proc logistic data = birth2007;
 class MRACE(param=ref ref='1') MARR(param=ref ref='1') RDMETH_REC(param=ref ref='4')
 		MAGERC(param=ref ref='7')  PRECARE_REC(param=ref ref='4') MEDUC(param=ref ref='8');
 model APGAR5R = MRACE MARR WTGAIN RDMETH_REC MAGERC PRECARE_REC MEDUC
 /link = clogit;
run;

*7;
proc logistic data = birth2007;
 class MRACE(param=ref ref='1') MARR(param=ref ref='1') RDMETH_REC(param=ref ref='4')
 		MAGERC(param=ref ref='7')  PRECARE_REC(param=ref ref='4') MEDUC(param=ref ref='8');
 model APGAR5R = MRACE MARR WTGAIN RDMETH_REC MAGERC PRECARE_REC MEDUC
 /link = clogit selection= stepwise sle=0.05 sls=0.05;
run;

*8;
proc logistic data = birth2007;
 class MRACE(param=ref ref='1') RDMETH_REC(param=ref ref='4')
 		MAGERC(param=ref ref='7')  PRECARE_REC(param=ref ref='4') MEDUC(param=ref ref='8');
 model APGAR5R = MRACE WTGAIN RDMETH_REC MAGERC PRECARE_REC MEDUC
 /link = clogit lackfit rsquare;
run;

*9;
data cigbirth2007;
set birth2007;
where CIG_REC = 'Y';
DAILYCIG_AVG = round((CIG_1+CIG_2+CIG_3)/3);
run;

proc genmod data = cigbirth2007;
 class MRACE(param=ref ref='1') MARR(param=ref ref='1')
 		MAGERC(param=ref ref='7')  PRECARE_REC(param=ref ref='4') MEDUC(param=ref ref='8');
 model DAILYCIG_AVG = MRACE MARR WTGAIN MAGERC PRECARE_REC MEDUC 
 / dist=poisson link=log type1 type3;
run;


*10;
proc genmod data = cigbirth2007;
 class MRACE(param=ref ref='1') MARR(param=ref ref='1')
 		MAGERC(param=ref ref='7')  PRECARE_REC(param=ref ref='4') MEDUC(param=ref ref='8');
 model DAILYCIG_AVG = MRACE MARR WTGAIN MAGERC PRECARE_REC MEDUC 
 / dist=poisson link=log scale=deviance type1 type3;
 output out=cigbirth2007_1 cooksd= cook1 ;
run;

proc print data=cigbirth2007_1;
 where cook1 > 1;
run;