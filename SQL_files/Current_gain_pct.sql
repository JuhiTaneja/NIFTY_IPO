-- current_gain percentage 

 select round(((CMP_NSE-Issue_Price)/Issue_Price)*100,2) as current_gain_percentage
 from ipo 