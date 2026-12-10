%macro fixname(badname); 
   %if %datatyp(%qsubstr(&badname,1,1))=NUMERIC 
      %then %let badname=_&badname;
   %let badname=%sysfunc(compress(
	%sysfunc(translate(&badname,_,%str( ))),,kn));
   %if %length(&badname)>32
      %then %substr(&badname,1,32);
   %else &badname;
%mend fixname;

%macro importcsv(file);
   options nonotes nosource;
   proc import 
      datafile="%superq(file)" 
      out=%fixname(%scan(&file,-2,/.\)) replace
      dbms=csv;
   run;
   options notes source;
%mend importcsv;
/* sample file for the macro to read */
filename sample "./2024 sales.csv";
data _null_;
  file sample;
  put 'region,units,price';
  put 'North,10,2.5';
  put 'South,7,3.1';
  put 'East,12,2.9';
  put 'West,5,3.4';
run;

%importcsv(./2024 sales.csv)

proc print data=_2024_sales;
run;
