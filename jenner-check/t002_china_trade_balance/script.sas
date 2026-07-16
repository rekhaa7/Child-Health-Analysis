/* From ChildHealthAnalysis.sas — Question 2 (China export/import data).
   Reads the yearly export/import figures (the repo's China#1.dat, inlined
   here so the bundle is self-contained), derives the trade balance
   (exports - imports), bins each year into a decade with if/then/else,
   and prints the 1980-and-later years with a WHERE filter. */
data china;
	input year total total_exports total_imports;
	balance=total_exports - total_imports;
	*trade balance;
	datalines;
1955  3.15  1.41  1.73
1956  3.21  1.65  1.56
1957  3.10  1.60  1.51
1958  3.87  1.98  1.89
1959  4.38  2.26  2.12
1960  3.81  1.86  1.95
1961  2.94  1.49  1.45
1962  2.66  1.49  1.17
1963  2.92  1.65  1.27
1964  3.46  1.92  1.55
1965  4.25  2.23  2.02
1966  4.61  2.37  2.25
1967  4.16  2.14  2.02
1968  4.05  2.10  1.95
1969  4.03  2.20  1.83
1970  4.59  2.26  2.33
1971  4.84  2.64  2.21
1972  6.30  3.44  2.86
1973 10.98  5.82  5.16
1974 14.57  6.95  7.62
1975 14.75  7.26  7.49
1976 13.43  6.86  6.58
1977 14.80  7.59  7.21
1978 20.64  9.75 10.89
1979 29.33 13.66 15.68
1980 37.82 18.27 19.55
1981 40.38 20.89 19.48
1982 39.30 21.82 17.48
1983 40.73 22.20 18.53
1984 49.77 24.42 25.36
1985 60.25 25.92 34.33
1986 60.10 27.01 33.08
1987 68.11 34.71 33.40
1988 80.49 40.64 39.85
1989 82.58 43.44 39.14
;
run;

data china;
	set china;
	drop total;
run;

proc print data=china;
	title 'Sum of total exports and imports';
run;

data balance;
	set china(keep=balance);
run;

proc print data=balance;
	title 'balance';
run;

data china;
	set china;
	if year >=1950 and year < 1960 then
		decade=1950;
	else if year >=1960 and year < 1970 then
		decade=1960;
	else if year >=1970 and year < 1980 then
		decade=1970;
	else if year >=1980 then
		decade=1980;
run;

proc print data=china;
	title 'Total Exports, Total Imports and Decade';
run;

proc print data=china;
	where year >=1980;
	title 'In Order of Year 1980';
run;
