options obs=100; /* cap input rows for the captured run */
libname GPW "%sysfunc(pathname(work))"; /* stand-in for C:\SAS\GPW */

/* sample rows in the shape of GPW.KRUK (Data, Kurs_otwarcia, Kurs_zamkniecia) */
data GPW.Kruk;
  length Data $10;
  input Data $ Kurs_otwarcia Kurs_zamkniecia;
  datalines;
2018-01-02 150.0 152.5
2018-01-03 152.5 151.0
2018-02-01 151.0 155.0
2018-02-02 155.0 157.5
2019-01-02 160.0 158.0
2019-01-03 158.0 161.0
2019-02-04 161.0 163.5
2020-03-02 170.0 168.0
2020-03-03 168.0 172.0
2020-04-01 172.0 175.5
;
run;
