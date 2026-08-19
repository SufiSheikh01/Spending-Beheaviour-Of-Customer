/* Adapted from "Data Analysis.sas" — (3) Monthly Spend of each Customer and
   (4) Monthly Repayment of each Customer. Original reads Spend/Repayment from
   proc import of Spend.xlsx / Repayment.xlsx; here the same shape is supplied
   inline via DATALINES so the bundle is self-contained. */
data Spend;
    input Customer $ Month $ Type $ Amount;
    datalines;
C001 Jan Grocery 120
C001 Jan Travel 300
C001 Feb Grocery 150
C002 Jan Fuel 80
C002 Feb Fuel 90
C003 Jan Grocery 200
C003 Feb Travel 500
C003 Feb Grocery 90
C004 Jan Entertainment 60
C004 Feb Entertainment 75
;
run;

data Repayment;
    input Customer $ Month $ Amount;
    datalines;
C001 Jan 400
C001 Feb 100
C002 Jan 90
C002 Feb 90
C003 Jan 250
C003 Feb 400
C004 Jan 70
C004 Feb 70
;
run;

/* (3) Monthly Spend of each Customer */
proc sql;
    create table MonthlySpend as
    select Customer, Month, sum(Amount) as Spend
    from Spend
    group by Customer, Month;
quit;

/* (4) Monthly Repayment of each Customer */
proc sql;
    create table MonthlyRepayment as
    select Customer, Month, sum(Amount) as Repayment
    from Repayment
    group by Customer, Month;
quit;

proc print data=MonthlySpend noobs;
    title "Monthly Spend by Customer";
run;

proc print data=MonthlyRepayment noobs;
    title "Monthly Repayment by Customer";
run;
