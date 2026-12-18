/* cap input rows for the captured run */
options obs=100;

/* small stand-in for the WHO_COVID_19_GLOBAL_DATA table the script reads */
data WHO_COVID_19_GLOBAL_DATA;
	length Country_code $2 Country $20 WHO_region $5;
	input Date_reported :yymmdd10. Country_code $ Country $ WHO_region $ New_cases New_deaths;
	format Date_reported yymmdd10.;
datalines;
2020-01-15 BR Brazil AMRO 0 0
2020-01-20 BR Brazil AMRO 1 0
2020-02-03 BR Brazil AMRO 2 0
2020-02-17 PT Portugal EURO 0 0
2020-03-09 PT Portugal EURO 5 0
2020-03-10 BR Brazil AMRO 7 1
;
run;
