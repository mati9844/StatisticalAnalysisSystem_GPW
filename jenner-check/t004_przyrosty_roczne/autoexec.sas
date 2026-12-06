options obs=100; /* cap input rows for the captured run */
libname GPW "%sysfunc(pathname(work))"; /* stand-in for C:\SAS\GPW */

/* sample rows in the shape of GPW.Kruk_R */
data GPW.Kruk_R;
  input Kurs_otwarcia Kurs_zamkniecia kurs_sredni rok;
  datalines;
150.0 152.5 151.25 2018
152.5 151.0 151.75 2018
151.0 155.0 153.00 2018
155.0 157.5 156.25 2018
160.0 158.0 159.00 2019
158.0 161.0 159.50 2019
161.0 163.5 162.25 2019
170.0 168.0 169.00 2020
168.0 172.0 170.00 2020
172.0 175.5 173.75 2020
;
run;

data GPW.Kruk_przyrosty;
retain kurs_poczatkowy;
retain kurs_koncowy;
set GPW.Kruk_R end=eof curobs=observ1;
if observ1 = 1 then do;
kurs_poczatkowy = kurs_sredni;
end;
if eof then do;
kurs_koncowy = kurs_sredni;
stopa_zwrotu = ((kurs_koncowy - kurs_poczatkowy)/kurs_poczatkowy)*100;
end;
przyrost_absolutny = kurs_sredni - kurs_poczatkowy;
przyrost_wzgledny = (kurs_sredni - kurs_poczatkowy)/kurs_poczatkowy;
run;
