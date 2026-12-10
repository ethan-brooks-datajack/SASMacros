%macro findxls(dir) / minoperator;
   %local fileref rc did n memname didc;
   %let rc=%sysfunc(filename(fileref,&dir));
   %let did=%sysfunc(dopen(&fileref));
   %if &did=0 %then %do;
      %put ERROR: Directory %upcase(&dir) does not exist.;
      %return;
   %end;
   %do n=1 %to %sysfunc(dnum(&did));
      %let memname=%sysfunc(dread(&did,&n));
      %if %upcase(%scan(&memname,-1,.)) in XLS XLSX %then 
         %put &dir/&memname;	
      %else %if %scan(&memname,2,.)= %then
         %findxls(&dir/&memname);	
   %end;
   %let didc=%sysfunc(dclose(&did));
   %let rc=%sysfunc(filename(fileref));
%mend findxls;

%macro importdriver(type=, dir=.);
  %local rc did didc;
  %let rc=%sysfunc(filename(fileref, &dir));
  %let did=%sysfunc(dopen(&fileref));
  %let didc=%sysfunc(dclose(&did));
  %let rc=%sysfunc(filename(fileref));
  %if &did=0 %then %do;
    %put ERROR: Directory %upcase(&dir) does not exist.;
    %return;
  %end;
  %let type=%upcase(&type);
  %if       &type=CSV %then %findcsv(&dir);
  %else %if &type=XLS %then %findxls(&dir);
  %else %do;
    %put ERROR: Valid Types are: CSV, XLS.;
    %put ERROR- XLS includes XLS and XLSX.;
  %end;
%mend importdriver;
/* stand-in folder holding the workbooks the macro looks for */
options dlcreatedir;
libname demo "./xlsdemo";
filename wb1 "./xlsdemo/budget.xlsx";
filename wb2 "./xlsdemo/notes.txt";
data _null_;
  file wb1; put 'x';
  file wb2; put 'y';
run;

%importdriver(type=xls, dir=./xlsdemo)
