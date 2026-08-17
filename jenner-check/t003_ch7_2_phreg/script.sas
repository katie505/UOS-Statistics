/* Adapted from Medical_Statistics/ch7-2.sas (HSV-2 예제) */
/* Source script runs the HSV-2 recurrence-time dataset through
   PROC PHREG (Cox proportional hazards regression) -- unmodified below. */

DATA hsv2;
   INPUT grp $ x time censor @@;
   IF grp="gd2" THEN trt=1;
   ELSE IF grp="pbo" THEN trt=0;
   CARDS;
     gd2 12   8 1  gd2 10  12 0  gd2  7  52 0  gd2 10  28 1
     gd2  6  44 1  gd2  8  14 1  gd2  8   3 1  gd2  9  52 0
     gd2 11  35 1  gd2 13   6 1  gd2  7  12 1  gd2 13   7 0
     gd2  9  52 0  gd2 12  52 0  gd2 13  36 1  gd2  8  52 0
     gd2 10   9 1  gd2 16  11 0  gd2  6  52 0  gd2 14  15 1
     gd2 13  13 1  gd2 13  21 1  gd2 16  24 0  gd2 13  52 0
     gd2  9 28 1  pbo 9   15 1  pbo 10  44 0  pbo 12   2 0
     pbo 7    8 1  pbo 7   12 1  pbo 7   52 0  pbo 7   21 1
     pbo 11  19 1  pbo 16   6 1  pbo 16  10 1  pbo 6   15 0
     pbo 15   4 1  pbo 9    9 0  pbo 10  27 1  pbo 17   1 1
     pbo 8   12 1  pbo 8   20 1  pbo 8   32 0  pbo 8   15 1
     pbo 14   5 1  pbo 13  35 1  pbo 9   28 1  pbo 15   6 1
   ;
   PROC PHREG DATA=hsv2;
        MODEL time*censor(0) =x  trt;
   RUN;
