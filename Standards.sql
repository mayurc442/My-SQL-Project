show databases;

use banking_db;
 show tables;
 select * from accounts;
 
select AccountID, Balance, 
case 
	when Balance>=50000 then "Premium Account"
    when Balance>=25000 then "Standard Account"
    else "Basic Account" end
    as Account_Category
    from accounts;
    
    
