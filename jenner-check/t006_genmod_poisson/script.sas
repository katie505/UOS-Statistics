/* Adapted from Regression_Analysis_2/RA2_HW_05_1.sas. The original
   script starts with `proc import datafile = 'C:\Users\daess\desktop\
   data1.xlsx' dbms = xlsx ...` -- replaced below with an inline DATA
   step of the same two columns (age, number) so the bundle is
   self-contained. PROC REG, PROC GENMOD (Poisson regression, both the
   linear-in-age and quadratic-in-age models) are unmodified from the
   source; the PROC GPLOT calls (SAS/GRAPH, superseded by ODS graphics)
   are dropped since they only re-plot data already summarized by
   PROC REG/PROC GENMOD's own model output. */

data hw1;
input age number;
cards;
20 5
22 6
24 8
26 9
28 11
30 12
32 14
34 15
36 15
38 17
40 16
42 18
44 17
46 15
48 14
50 12
52 10
54 8
56 6
58 5
;

proc reg data = hw1;
model number = age;
run;

proc genmod data = hw1;
model number = age / dist = poisson link = log type3;
output out = b pred = predicted resdev = resid;
run;

data c;
set hw1;
age2 = age**2;

proc genmod data = c;
model number = age age2 / dist = poisson link = log type3;
output out = d pred = predicted resdev = resid;
run;

proc print data = d;
run;
