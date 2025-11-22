-- listing gain

select round(((Listing_Price-Issue_Price)/Listing_Price) *100,2) as listing_gain_pct from ipo