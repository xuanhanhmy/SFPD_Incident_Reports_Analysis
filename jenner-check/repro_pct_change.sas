/* Annual percentage change in incidents, as in generalAnalysis, on simulated yearly counts. */
data sorted;
	input Incident_SubCategory :$20. Incident_Year Count;
	datalines;
Burglary 2018 200
Burglary 2019 100
Burglary 2020 50
Burglary 2021 100
Larceny 2018 1000
Larceny 2019 1100
Larceny 2020 880
Larceny 2021 1100
;
run;

/* Your calculation: the change is divided by the later year's count */
data percentChanges;
	set sorted;
	by Incident_SubCategory notsorted;
	Percent_Change = round((Count - lag(Count)) / Count * 100, .01);
	if first.Incident_SubCategory then Percent_Change = 0;
	drop Count;
run;

/* Divided by the earlier year's count */
data percentChangesFixed;
	set sorted;
	by Incident_SubCategory notsorted;
	Percent_Change = round((Count - lag(Count)) / lag(Count) * 100, .01);
	if first.Incident_SubCategory then Percent_Change = 0;
	drop Count;
run;

title 'Before: divided by the later year';
proc print data=percentChanges noobs; run;
title 'After: divided by the earlier year';
proc print data=percentChangesFixed noobs; run;
