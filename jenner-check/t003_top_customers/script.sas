/* Adapted from "Data Analysis.sas" — (5) Find highest paying 10 customers.
   Original reads Repayment from proc import of Repayment.xlsx; here the same
   shape is supplied inline via DATALINES so the bundle is self-contained. */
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
C005 Jan 500
C005 Feb 500
C006 Jan 300
C006 Feb 200
;
run;

proc sql;
    create table MonthlyRepayment as
    select Customer, Month, sum(Amount) as Repayment
    from Repayment
    group by Customer, Month;
quit;

proc sql;
    create table CustomerRepay as
    select Customer, sum(Repayment) as TotalRepayment
    from MonthlyRepayment
    group by Customer
    order by TotalRepayment desc;
quit;

proc sql outobs=10;
    create table Top10Customers as
    select Customer, TotalRepayment
    from CustomerRepay;
quit;

proc print data=Top10Customers noobs;
    title "Highest paying customers (ranked by total repayment)";
run;
