/* Adapted from "Data Analysis.sas" — (8) Most profitable segment.
   Original reads Customer/Spend/Repayment from proc import of the three xlsx
   files; here the same shapes are supplied inline via DATALINES so the
   bundle is self-contained. */
data Customer;
    input Customer $ Age Segment $ Limit;
    datalines;
C001 24 Silver 5000
C002 35 Gold 15000
C003 45 Gold 15000
C004 52 Platinum 25000
C005 29 Silver 4000
C006 61 Platinum 30000
;
run;

data Spend;
    input Customer $ Month $ Type $ Amount;
    datalines;
C001 Jan Grocery 120
C002 Jan Fuel 200
C003 Jan Grocery 180
C004 Jan Entertainment 300
C005 Jan Grocery 90
C006 Jan Travel 400
;
run;

data Repayment;
    input Customer $ Month $ Amount;
    datalines;
C001 Jan 400
C002 Jan 250
C003 Jan 150
C004 Jan 280
C005 Jan 60
C006 Jan 500
;
run;

proc sql;
    create table MostProfitableSegment as
    select c.Segment, sum(r.Amount - s.Amount) as Profit
    from Customer c
    inner join Spend s on c.Customer = s.Customer
    inner join Repayment r on c.Customer = r.Customer and s.Month = r.Month
    group by c.Segment
    having calculated Profit > 0
    order by Profit desc;
quit;

proc print data=MostProfitableSegment noobs;
    title "Most profitable customer segments";
run;
