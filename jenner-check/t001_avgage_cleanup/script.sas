/* Adapted from "Data Analysis.sas" — (1) Calculate Average Age & Replace under 18.
   Original reads Customer from proc import of Customer Aquisition.xlsx; here the
   same shape is supplied inline via DATALINES so the bundle is self-contained. */
data Customer;
    input Customer $ Age Segment $ Limit;
    datalines;
C001 24 Silver 5000
C002 17 Silver 3000
C003 45 Gold 15000
C004 52 Platinum 25000
C005 16 Silver 2500
C006 33 Gold 12000
C007 61 Platinum 30000
C008 29 Silver 4000
C009 40 Gold 11000
C010 22 Silver 3500
;
run;

proc means data=Customer noprint;
    var Age;
    output out=AverageAge(drop=_type_ _freq_) mean=AvgAge;
run;

data Customer;
    set Customer;
    if Age < 18 then Age = 18;
run;

proc print data=Customer noobs;
    title "Customer table after under-18 cleanup";
run;

proc print data=AverageAge noobs;
    title "Average age (pre-cleanup)";
run;
