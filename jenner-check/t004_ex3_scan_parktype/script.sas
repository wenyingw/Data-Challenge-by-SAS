/* mock stand-in for data_sas.np_summary */
data np_summary;
	input Reg :$3. Type :$3. ParkName $ 6-45;
	datalines;
PW NP Acadia National Park
PW NP Big Bend National Park
PW NM Cabrillo National Monument
PW PR Big Cypress National Preserve
;
run;

libname data_sas (work);

data work.np_summary2;
    set data_sas.np_summary;
    ParkType=scan(ParkName, -1);
    keep Reg Type ParkName ParkType;
run;

proc print data=work.np_summary2;
run;
