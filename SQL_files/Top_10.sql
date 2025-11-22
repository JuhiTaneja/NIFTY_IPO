-- top 10 companies by listing gain 

select Company_Name,Listing_Gain_Pct from ipo
order by Listing_Gain_Pct limit 10