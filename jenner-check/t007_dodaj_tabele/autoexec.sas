options obs=100; /* cap input rows for the captured run */
libname GPW "%sysfunc(pathname(work))"; /* stand-in for C:\SAS\GPW */

/* sample rows in the shape of GPW.KRUK */
data GPW.Kruk;
  length Data $10;
  input Data $ Kurs_otwarcia Kurs_zamkniecia;
  datalines;
2002-01-02 10.0 10.5
2002-01-03 10.5 10.1
2003-01-02 11.0 11.4
2003-01-03 11.4 11.2
2004-02-02 12.0 12.5
;
run;
