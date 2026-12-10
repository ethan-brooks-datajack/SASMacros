%macro fixname(badname); 
   %if %datatyp(%qsubstr(&badname,1,1))=NUMERIC 
      %then %let badname=_&badname;
   %let badname=%sysfunc(compress(
	%sysfunc(translate(&badname,_,%str( ))),,kn));
   %if %length(&badname)>32
      %then %substr(&badname,1,32);
   %else &badname;
%mend fixname;

%put NOTE1: [%fixname(bad name #1)];
%put NOTE2: [%fixname(123Bad na!@#$*-%^me)];
%put NOTE3: [%fixname(1234456890-234589-24589-234589-89-234589-234)];
