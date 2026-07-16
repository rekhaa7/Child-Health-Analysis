/* From ChildHealthAnalysis.sas — Question 1.
   Enter the (x, y) pairs into a SAS data set called z, then report the
   mean and standard deviation of each variable. */
data z;
	input x 1 y 3-6;
	datalines;
1 3.2
2 4.5
3 5.2
4 9.3
5 11.6
;
run;

proc print data=z;
run;

proc means data=z N mean std;
	title "Mean and Standard deviation of x and y";
run;
