/* mock stand-in for data_sas.eu_occ */
data eu_occ;
	input Country :$10. YearMon :$7. Hotel ShortStay Camp;
	datalines;
Austria 2017M09 1200000 300000 150000
Austria 2017M10 1100000 250000 90000
Belgium 2017M09 800000 120000 60000
;
run;

libname data_sas (work);

data work.eu_occ_total;
    set data_sas.eu_occ;
    Year=substr(YearMon,1,4);
    Month=substr(YearMon,6,2);
    ReportDate=mdy(Month,1,Year);
    Total=Hotel + ShortStay + Camp;
    format Hotel ShortStay Camp Total COMMA10.;
    format ReportDate Date9.;
    Keep Country Hotel ShortStay Camp ReportDate Total;
run;

proc print data=work.eu_occ_total;
run;
