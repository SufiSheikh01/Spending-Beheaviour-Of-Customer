/* Adapted from "Data Analysis.sas" — (11) Interest of 2.9% on due amounts and
   (12) Surplus = Repay > Spend. Original reads Customer/Spend/Repayment from
   proc import of the three xlsx files; here the same shapes are supplied
   inline via DATALINES so the bundle is self-contained. */
data Customer;
    input Customer $ Age Segment $ Limit;
    datalines;
C001 24 Silver 5000
C002 35 Gold 15000
C003 45 Gold 15000
C004 52 Platinum 25000
;
run;

data _SpendRaw;
    input Customer $ Month $ Amount;
    datalines;
C001 Jan 120
C001 Feb 300
C002 Jan 200
C002 Feb 90
C003 Jan 180
C003 Feb 220
C004 Jan 300
C004 Feb 260
;
run;

data _RepayRaw;
    input Customer $ Month $ Amount;
    datalines;
C001 Jan 400
C001 Feb 100
C002 Jan 90
C002 Feb 90
C003 Jan 150
C003 Feb 400
C004 Jan 280
C004 Feb 240
;
run;

proc sql;
    create table MonthlySpend as
    select Customer, Month, sum(Amount) as Spend
    from _SpendRaw
    group by Customer, Month;
quit;

proc sql;
    create table MonthlyRepayment as
    select Customer, Month, sum(Amount) as Repayment
    from _RepayRaw
    group by Customer, Month;
quit;

proc sort data=Customer;
    by Customer;
run;
proc sort data=MonthlySpend;
    by Customer;
run;
proc sort data=MonthlyRepayment;
    by Customer;
run;

/* (11) Interest of 2.9% on due amounts */
data DueInterest;
    merge MonthlyRepayment MonthlySpend(keep=Customer Spend) Customer(keep=Customer Limit);
    by Customer;
    DueAmount = Repayment - Spend;
    if DueAmount < 0 then do;
        Interest = abs(0.029 * DueAmount);
    end;
    else do;
        Interest = 0;
    end;
    keep Customer DueAmount Interest;
run;

/* (12) Surplus = Repay > Spend */
data SurplusAmount;
    merge MonthlyRepayment MonthlySpend(keep=Customer Spend) Customer(keep=Customer Limit);
    by Customer;
    Surplus = Repayment - Spend;
    if Surplus > 0 then do;
        SurplusAmount = Surplus + (0.02 * Surplus);
    end;
    else do;
        SurplusAmount = 0;
    end;
    keep Customer Surplus SurplusAmount;
run;

proc print data=DueInterest noobs;
    title "Due amount and interest (2.9% of shortfall)";
run;

proc print data=SurplusAmount noobs;
    title "Surplus amount (2% bonus on positive surplus)";
run;
