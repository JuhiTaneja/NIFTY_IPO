-- nifty weekly return 

select t1.Nifty_Date,
round(((t1.Close-t2.Close)/t2.Close)*100,2)
as Nifty_weekly_Return 
from nifty_50_data as t1
join nifty_50_data as t2 
on t1.Nifty_Date=DATE_ADD(t2.Nifty_Date, INTERVAL 7 DAY);