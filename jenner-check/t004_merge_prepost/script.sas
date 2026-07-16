/* From ChildHealthAnalysis.sas — Question 4 (pre/post-test merge).
   Enters the One and Two data sets, sorts each by ID, merges them by ID into
   OneTwo, then drops any record with a missing pre- or post-score to produce
   the analysis-ready OneTwo2. */
DATA One;
	input ID Name $ Prescore;
	datalines;
11 Joe 19
13 Darcy 22
12 Ted 21
14 Jenny 23
16 Chris 17
18 Jane 21
19 Jeff 24
15 Bill 18
17 Bill 22
;
run;

proc print data=One;
	title 'Table One';
run;

data Two;
	input ID Postscore;
	datalines;
12 22
11 39
13 42
17 42
14 21
19 18
15 11
16 37
20 21
;
run;

proc print data=Two;
	title 'Table Two';
run;

proc sort data=One;
	by ID;
run;

proc sort data=Two;
	by ID;
run;

data OneTwo;
	merge One Two;
	by ID;
run;

proc print data=OneTwo;
	title 'Merged-Sorted One Two tables';
run;

data OneTwo2;
	set OneTwo;
	if Prescore=. or Postscore=. then
		delete;
run;

proc print data=OneTwo2;
	title 'OneTwo with No Missing Values';
run;
