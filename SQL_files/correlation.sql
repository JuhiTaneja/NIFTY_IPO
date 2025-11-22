 -- correlation 
 
 

select 
( sum((Subscription_Heat - avg_x)*(Listing_Gain_Pct - avg_y)))/
( SQRT(SUM(POW(Subscription_Heat - avg_x, 2))) *
        SQRT(SUM(POW(Listing_Gain_Pct - avg_y, 2)))
    ) AS correlation
FROM ipo
CROSS JOIN (
    SELECT 
        AVG(Subscription_Heat) AS avg_x,
        AVG(Listing_Gain_Pct) AS avg_y
    FROM ipo
) AS avg_table;