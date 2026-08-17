/* Adapted from Medical_Statistics/ch7-1.sas */
/* Source script runs a remission-time survival dataset through
   PROC LIFETEST with the Kaplan-Meier method -- unmodified below. */

DATA rem;
INPUT time censor @@;
CARDS;
 3.0  1    4.0  0    4.5  1    4.5  1
 5.5  1    6.0  1    6.4  1    6.5  1
 7.0  1    7.5  1    8.4  0   10.0  1
10.0  0   12.0  1   15.0  1
;

PROC LIFETEST data=rem  METHOD=KM PLOTS=survival ;
     ods select SurvivalPlot;
     TIME  time*censor(0);
RUN;

/* <표 7.9> 두집단 생존자료의 생존함수의 비교 */

DATA M1;
INPUT time censor group @@ ;
CARDS;
33.7 0 1  3.9 1 1 10.5 1 1  5.4 1 1 19.5 1 1
23.8 0 1  7.9 1 1 16.9 0 1 16.6 0 1 33.7 0 1
17.1 0 1
 8.0 1 2 26.9 0 2 21.4 0 2 18.1 0 2 16.0 0 2
 6.9 1 2 11.0 0 2 24.8 0 2 23.0 0 2  8.3 1 2
10.8 0 2 12.2 0 2 12.5 0 2 24.4 1 2  7.7 1 2
14.8 0 2  8.2 0 2  8.2 0 2  7.8 0 2
;
/* SYMBOL statements are global SAS/GRAPH statements, not PROC LIFETEST
   statements -- moved ahead of the PROC step (their intended position)
   since SAS rejects them inside the LIFETEST statement block. */
SYMBOL1 V=NONE COLOR=BLACK LINE=1;
SYMBOL2 V=NONE COLOR=BLACK LINE=2;
PROC LIFETEST data=m1 PLOTS=(S) ;
     TIME  time*censor(0);
     STRATA group;
RUN;
