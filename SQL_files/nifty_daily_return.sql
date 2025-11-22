-- nifty daily return=(close-previous close)/previous close

select today.Nifty_Date, round(((today.close-yesterday.close)/yesterday.close)*100,2) as Nifty_Daily_return 
from nifty_50_data as today 
join nifty_50_data as yesterday 
on today.Nifty_Date=DATE_ADD(yesterday.Nifty_Date,interval 1 Day);