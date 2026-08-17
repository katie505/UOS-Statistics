/* Adapted from Medical_Statistics/ch4.sas (로짓 분석 예제 4-1, 4-2) */
/* Source script runs PROC LOGISTIC in three ways against the liver
   dataset (fit, scored prediction, effect plot) plus a second grouped
   (FREQ-weighted) logistic fit -- unmodified below. The one change is
   dropping a `liver1` re-read of the same data from a hardcoded local
   path (C:\Users\UOS\Desktop\TA\liver.txt) that the script never uses
   downstream of that DATA step. */

DATA liver;
INPUT trt $ remission y @@;
CARDS;
A   3   0 A 3   1
A   3   1 A 6   1
A   15  0 A 6   1
A   6   1 A 6   1
A   15  0 A 15  0
A   12  0 A 18  0
A   6   1 A 15  0
A   6   1 A 15  0
A   12  1 A 9   0
A   6   1 A 6   0
A   6   0 A 6   0
A   3   1 A 18  0
A   9   0 A 12  1
A   6   0 A 9   1
A   9   1 A 3   0
A   9   1 A 12  0
A   12  0 A 3   0
A   12  0 A 12  0
A   12  0 A 9   1
A   6   1 A 12  0
A   6   0 A 15  1
A   9   0 A 3   1
A   9   0 A 9   0
A   9   0 A 9   0
A   9   1 A 12  1
A   3   1 B 9   1
B   3   0 B 12  1
B   3   1 B 3   1
B   15  1 B 9   1
B   12  1 B 3   1
B   9   1 B 15  1
B   9   1 B 6   1
B   9   1 B 6   1
B   12  0 B 9   0
B   15  0 B 15  1
B   9   0 B 9   0
B   12  1 B 3   1
B   6   1 B 6   1
B   12  0 B 12  0
B   12  1 B 3   1
B   12  1 B 3   1
B   12  1 B 6   1
B   6   1 B 9   1
B   15  0 B 15  0
B   12  0 B 9   0
B   12  0 B 15  0
B   18  1 B 12  0
B   15  1 B 15  0
B   15  0 B 18  0
B   18  1 B 18  0
B   18  0 B 6   1
;

/* LOGISTIC regression */
PROC LOGISTIC data=liver DESCENDING;
CLASS trt;
MODEL y=trt remission/SCALE=NONE AGGREGATE;
RUN;

ods graphics on;
PROC LOGISTIC data=liver  DESCENDING plots(only)=(effect);;
CLASS trt;
MODEL y=trt remission/SCALE=NONE AGGREGATE;
output out=pdata  predicted = pred_prob;
RUN;

PROC PRINT data = pdata; run;

PROC LOGISTIC DESCENDING data=liver  outmodel=predmodel noprint   ;
CLASS trt;
MODEL y=trt remission/SCALE=NONE AGGREGATE;
RUN;

DATA new;
INPUT trt $ remission ;
CARDS;
A   13
B  7
;
run;

PROC LOGISTIC inmodel=predmodel  ;
    score data=new out=newprob;
RUN;

proc print data=newprob; run;

/*=======================================================================*/
/*로짓 분석 : 예제 4-2 [표 4.9]*/
DATA cure;
INPUT type $ trt $ outcome $ count @@;
CARDS;
T A cured 65  T A uncured 18
M B cured 100 M B uncured 13
T C cured 56  T C uncured 38
M A cured 80  M A uncured 15
T B cured 29  T B uncured 9
M C cured 78  M C uncured 22
;

PROC LOGISTIC;
FREQ count;
CLASS type trt;
MODEL outcome =type trt/SCALE=NONE AGGREGATE;
RUN;
