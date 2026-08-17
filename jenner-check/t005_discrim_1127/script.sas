/* Adapted from Multivariate_Statistics/1127.sas (first exercise: credit
   card ownership discriminant analysis on income/size). The original
   script starts with `proc import datafile = 'C:\Users\daess\desktop\
   income.csv' dbms = csv ...` -- replaced below with an inline DATA
   step of the same three columns (own $, income, size) so the bundle
   is self-contained; every PROC DISCRIM call after that point, and the
   held-out `test` scoring step, are unmodified from the source. */

data income;
input own $ income size;
cards;
yes 60.0 3.0
yes 85.5 3.5
yes 64.8 3.1
yes 61.5 2.2
yes 87.0 3.4
yes 110.1 4.5
yes 91.9 3.6
no  45.0 2.0
no  55.5 2.3
no  38.0 1.9
no  27.0 1.8
no  33.0 2.2
no  62.0 2.9
no  49.5 2.5
yes 75.5 2.9
yes 95.2 3.9
no  41.2 2.6
yes 68.4 3.3
no  50.0 2.4
yes 79.9 3.7
;

proc print data = income;
run;

/*income 데이터에서 2번째 열 own을 분류*/
proc discrim data = income pool = yes out = local; /*pool = yes : 합동공분산을 쓰겠다.무조건 선형*/
class own;
var income size;
run;

proc discrim data = income pool = yes
listerr out = local; /*pool = yes : 합동공분산을 쓰겠다.*/
class own;
var income size;
run;

proc print data = local;
run; /*결과창에서 _INTO_만 보면 됨.*/

data test;
input xvalues own_test $ income size;
cards;
1 . 60.5 19.5
2 . 79.0 18.0
3 . 88.0 17.0
;
proc print data = test;
run;

proc discrim data = local testdata = test
testout = test_out;
class own;
var income size;
run;

proc print data = test_out;
run;
