-- Subscription Heat Index

-- Total excitement for IPO


SELECT Company_Name, round((QIB_Subscription + NII_Subscription + RII_Subscription),2) AS Subscription_Heat FROM ipo;

alter table ipo 
add column Subscription_Heat DOUBLE;

UPDATE ipo
SET Subscription_Heat = 
    round((QIB_Subscription + NII_Subscription + RII_Subscription)/3,2);
    



