/* cap input rows for the captured run */
options obs=100;

/* sample stand-ins for the work.countries and work.employees tables the script reads
   (the original imports them from Countries.xlsx and Employees.xlsx) */
data work.countries;
	length code $2 name $20;
	input code $ name $;
	datalines;
CA Canada
CH China
CO Colombia
HR Croatia
RS Serbia
DE Germany
CU Cuba
;
run;

data work.employees;
	length first_name $12 last_name $12 country_code $2;
	input first_name $ last_name $ country_code $;
	datalines;
Ana Jovic RS
Marko Petrovic RS
Ivan Horvat HR
Li Wei CH
Chen Yu CH
Wang Fang CH
Maria Lopez CO
Juan Garcia CO
John Smith CA
Emma Brown CA
Luis Perez CU
Hans Muller DE
;
run;
