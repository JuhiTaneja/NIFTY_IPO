select Listing_Date,Company_Name,count(*) from ipo 
group by Listing_Date,Company_Name;


alter table ipo add column id int auto_increment primary key ;

select * from ipo;


Delete t1 
from ipo as t1 
join ipo as t2 
on t1.Company_Name=t2.Company_Name
and t1.Listing_Date=t2.Listing_Date 
where t1.id>t2.id;

select Listing_Date,Company_Name,count(*) from ipo 
group by Company_name,Listing_Date 
having count(*)>1;



-- checking for the null values 

select
Sum(case when Listing_Date is null then 1 else 0 end) as null_date,
sum(case when Company_Name is null then 1 else 0 end) as null_company
from 
ipo ;


Describe ipo;