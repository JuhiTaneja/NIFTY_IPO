-- IPO Success rate

select round((sum(case when (Listing_Gain_Pct)>0 then 1 else 0 end) /count(*))*100,2) as IPO_Success_Rate from ipo