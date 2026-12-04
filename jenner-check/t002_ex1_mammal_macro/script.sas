/* mock stand-in for data_sas.np_species */
data np_species;
	input Category :$10. Record_Status :$12. Abundance :$8. Seasonality :$8. Conservation_Status :$8.;
	datalines;
Mammal Approved Common Summer LC
Mammal Approved Rare Winter LC
Mammal Approved Common Summer EN
Mammal In_Review Rare Winter LC
Amphibian Approved Common Summer LC
Amphibian Approved Rare Winter LC
Amphibian In_Review Common Summer EN
Amphibian Approved Common Summer LC
Bird Approved Common Summer LC
;
run;

libname data_sas (work);

data work.Mammal;
    set data_sas.np_species;
    where Category="Mammal";
    drop Abundance Seasonality Conservation_Status;
run;

proc freq data=work.Mammal;
	tables Record_Status;
run;

%let Type = Amphibian;

data &Type;
    set data_sas.np_species;
    where Category="&Type";
    drop Abundance Seasonality Conservation_Status;
run;

proc freq data = &Type;
	tables Record_Status;
run;
