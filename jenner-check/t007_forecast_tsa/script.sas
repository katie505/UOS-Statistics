/* Adapted from Time_Series_Analysis/TSA_HW_03.sas. The original script
   starts with `infile 'C:\Users\daess\desktop\mindex.txt'; input mindex
   @@;` -- replaced below with an inline CARDS list of the same single
   series so the bundle is self-contained; the date-construction logic
   (intnx from 1jan86, monyy. format) and every PROC FORECAST /
   PROC SGPLOT call are otherwise unmodified from the source. */

data mindex;
input mindex @@;
date = intnx('month','1jan86'd,_n_-1);
format date monyy.;
cards;
10.1 10.4 10.6 10.9 11.2 11.5 11.7 12.0 12.3 12.6 12.8 13.1
13.4 13.7 14.0 14.2 14.5 14.8 15.1 15.4 15.6 15.9 16.2 16.5
16.8 17.0 17.3 17.6 17.9 18.2 18.5 18.7 19.0 19.3 19.6 19.9
;
run;

proc sgplot data=mindex;
series x=date y=mindex;
run;

proc forecast data=mindex
interval=month method=expo out=out1 outest=est1
weight=0.2 trend=1 lead=6 outfull outresid;
id date; var mindex; run;

proc sgplot data=out1;
series x=date y=mindex / group=_type_;
where _type_^='RESIDUAL';
yaxis values=(0 to 30 by 5); run;

proc forecast data=mindex
interval=month method=expo out=out2 outest=est2
weight=0.2 trend=1 astart=9.3 lead=6 outfull outresid;
id date; var mindex; run;

proc print data=out2;
run;
