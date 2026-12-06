options obs=100; /* cap input rows for the captured run */
libname GPW "%sysfunc(pathname(work))"; /* stand-in for C:\SAS\GPW */

/* sample rows in the shape of GPW.EUR_USD_KRUK */
data GPW.EUR_USD_KRUK;
  input data :yymmdd10. usd_sredni euro_sredni kurs_sredni;
  format data yymmdd10.;
  datalines;
2020-01-02 3.8000 4.2571 152.1
2020-01-03 3.8213 4.2569 153.4
2020-01-07 3.7861 4.2347 151.8
2020-01-08 3.8123 4.2465 154.0
2020-01-09 3.7990 4.2400 155.2
2020-01-10 3.8050 4.2510 153.9
2020-01-13 3.8300 4.2650 156.7
2020-01-14 3.8150 4.2490 157.1
;
run;
