/* Adapted from "Data Analysis.sas" — (7) Age group with the highest spending.
   Original reads Customer/Spend from proc import of Customer Aquisition.xlsx
   and Spend.xlsx; here the same shapes are supplied inline via DATALINES so
   the bundle is self-contained. */
data Customer;
    input Customer $ Age Segment $ Limit;
    datalines;
C001 24 Silver 5000
C002 35 Gold 15000
C003 45 Gold 15000
C004 52 Platinum 25000
C005 65 Platinum 30000
C006 19 Silver 4000
;
run;

data Spend;
    input Customer $ Month $ Type $ Amount;
    datalines;
C001 Jan Grocery 120
C002 Jan Fuel 200
C003 Jan Grocery 180
C004 Jan Entertainment 300
C005 Jan Travel 400
C006 Jan Grocery 90
;
run;

proc sql;
    create table AgeGroupSpending as
    select
        case
            when c.Age between 18 and 30 then '18-30'
            when c.Age between 31 and 50 then '31-45'
            when c.Age between 51 and 70 then '46-60'
            else '60+'
        end as AgeGroup,
        sum(s.Amount) as TotalSpend
    from Customer c
    inner join Spend s on c.Customer = s.Customer
    group by calculated AgeGroup
    order by TotalSpend desc;
quit;

proc print data=AgeGroupSpending noobs;
    title "Total spend by age group";
run;
