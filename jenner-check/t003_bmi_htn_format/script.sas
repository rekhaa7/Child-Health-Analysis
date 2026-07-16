/* From ChildHealthAnalysis.sas — Question 3 (South African child-health study).
   Reads a subset of the study records (the repo's btt.dat, inlined here so the
   bundle is self-contained), computes BMI at 5 years, classifies the mother's
   blood pressure at birth into four hypertension categories with if/then/else,
   and labels those categories with PROC FORMAT. */
data SouthAfrican;
	input id sec bweight gestage momage parity mdbp msbp momedu mmedaid socio dpb5
		sbp5 ht5 wt5 hdl5 ldl5 trig5 smoke5 memaid5 socio5;
	datalines;
   1 2 2590 38 23 0  70 110 3 2 1  47  99 1.025 13.5 1.15 1.95 1.01 0 2 1
   2 2 3600 38 38 2  80 110 1 2 1  51 112 1.123 18.5 1.19 1.84 0.33 1 2 1
   3 1 3420 36 16 0  50  90 3 2 1  65 115 1.090 19.8 0.91 2.61 0.48 1 2 1
   4 1 3070 37 16 0  60 110 3 2 2  69 106 1.113 20.4 0.91 2.17 1.33 0 2 2
   5 1 3015 38 27 1  80 120 4 2 1  58 103 1.065 18.3 0.80 2.42 1.29 1 2 1
   6 1 3000 38 25 2  60 100 3 2 1  50  91 1.063 17.3 1.18 1.07 1.31 1 2 1
   7 1 3360 38 24 1  70 100 3 2 1  62 100 1.112 19.2 0.84 2.92 0.84 1 2 1
   8 1 3700 37 24 1  80 110 4 2 1  73 126 1.134 19.5 0.90 1.23 1.41 1 2 1
   9 1 2600 38 17 0  60  90 3 2 1  50  95 1.039 16.6 1.04 2.74 1.15 0 2 1
  10 1 2990 38 19 0  80 120 2 2 1  59 110 1.118 17.9 0.85 1.64 0.53 1 2 3
  11 2 2950 37 23 1  50 100 3 2 2  88 131 1.074 16.9 1.17 1.76 0.50 0 2 2
  12 2 3940 38 19 0  80 120 3 2 1  74 122 1.155 19.8 0.74 1.92 0.90 1 2 1
  13 1 3040 40 21 1  60 110 1 2 1  65  99 1.061 15.9 1.07 1.53 0.84 1 2 1
  14 1 2890 38 17 0  80 120 2 2 3  67 131 1.137 19.3 0.95 2.04 2.36 1 2 1
  15 1 2880 37 22 0  70 110 3 2 1  57 108 1.052 17.0 0.69 2.44 0.73 0 2 2
  16 2 3400 37 34 1  80 120 3 2 3  46  85 1.072 18.4 1.66 2.22 1.05 1 1 4
  17 1 3760 37 26 1  70 110 3 2 1  63 101 1.116 21.3 1.39 2.27 0.93 1 2 1
  18 2 3210 38 30 1  60  90 3 2 1  53  90 1.074 16.6 0.85 3.69 1.07 0 2 1
  19 1 3700 39 17 0  70 120 3 2 1  62 103 1.030 17.4 1.12 2.83 0.47 0 2 1
  20 1 2540 37 18 0  70 100 2 2 1  63 116 1.058 16.4 0.81 3.54 0.80 1 2 1
  21 2 3280 38 21 0  70 100 3 2 1  62 104 1.078 19.5 1.03 2.78 1.30 0 2 1
  22 1 2950 37 22 1  70 100 4 2 2  60 100 1.072 15.1 1.25 3.71 2.27 1 2 2
  23 1 2705 36 27 1  90 130 4 2 1  67 104 1.138 18.3 1.23 2.46 0.77 1 2 1
  24 1 3230 38 33 5  60  80 1 2 1  70 111 1.197 22.3 1.47 1.11 1.35 0 2 1
  25 2 3140 39 30 2  80 110 3 2 2  66 113 1.088 22.3 1.23 2.70 1.22 1 2 1
  26 1 3120 38 20 0  80 120 4 2 1  78 135 1.100 20.3 0.69 2.81 0.74 1 2 2
  27 1 2485 39 35 1  80 110 2 2 1  62 104 1.090 17.6 0.90 2.60 0.70 0 2 1
  28 2 3750 38 26 2  70 120 3 2 1  68 107 1.093 17.4 0.88 1.23 1.56 1 2 1
  29 2 3200 38 29 0  70 110 4 2 2  52 104 1.124 19.8 1.11 2.08 0.56 1 1 2
  30 2 4075 40 24 0  60 100 3 2 1  61 106 1.066 19.1 1.24 2.00 0.44 1 2 1
  31 1 3200 38 28 2  70 100 3 2 3  70 111 1.085 17.0 1.38 2.34 1.32 1 2 1
  32 1 2910 38 27 1  70 100 1 2 1  68 126 1.070 18.3 1.60 1.28 1.48 0 2 1
  33 1 3490 40 30 1  70 100 4 1 1  68 112 1.098 18.9 0.84 2.41 1.14 0 1 4
  34 1 3250 39 20 0  70 120 3 2 1  60 102 1.096 21.7 1.38 2.13 0.43 1 2 1
  35 2 3400 40 22 0  60 100 4 2 2  58  86 1.138 19.6 0.79 2.75 1.25 0 2 3
;
run;

data SouthAfrican;
	set SouthAfrican;
	BMI=wt5 /(ht5*ht5);
run;

data SouthAfrican_new;
	set SouthAfrican (obs=10 keep=id ht5 wt5 BMI);
run;

proc print data=SouthAfrican_new;
	title 'South African children with BMI data';
run;

data SouthAfrican;
	set SouthAfrican(obs=30);
	if msbp >=140 and mdbp>=90 then
		htn=1;
	*Hyertension;
	else if msbp >=140 and mdbp<90 then
		htn=2;
	*Isolated Systolic Hypertension;
	else if msbp < 140 and mdbp>=90 then
		htn=3;
	* Isolated diastolic hypertension;
	else if msbp <140 and mdbp< 90 then
		htn=4;
	*Normotensive;
run;

proc format;
	value htnfmt 1='Hyertension' 2='Isolated Systolic Hypertension'
		3='Isolated diastolic hypertension' 4='Normotensive';
run;

data SouthAfrican;
	set SouthAfrican;
	format htn htnfmt.;
run;

proc print data=SouthAfrican;
	var id msbp mdbp htn;
	title 'child id, sbp, dbp and classification';
run;
