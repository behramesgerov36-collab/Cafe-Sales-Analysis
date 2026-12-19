--Sual 1:Hansı məhsul ən çox gəlir gətirir?
SELECT
	item as mehsul,
    sum(total_spent) as gelir
from cafe_sales
group by item 
order by 2 desc

Sual 2:2023-cü il üzrə kafenin gəliri aylar üzrə necə dəyişib? 
--Hansı ay ən yüksək, hansı ən aşağı gəlir gətirib? 
with yekun as(select substr(transaction_date,4,2)||'.'||substr(transaction_date,7,4) as tarix,
sum(total_spent) as total 
from cafe_sales
where transaction_date<>''
group by substr(transaction_date,4,2)||'.'||substr(transaction_date,7,4))
select tarix,total from yekun
where total=(select min(total) from yekun)
OR
total=(select max(total) from yekun)

Sual 3:--müştərilər hansı ödəniş üsulunu daha çox seçir və hansı üsulla gəlir daha çoxdur? 
select 
	payment_method as odenis_usulu,
	count(*) as say,
    sum(total_spent)
from cafe_sales
group by 
	payment_method
order by 2 desc,3 desc

Sual 4:satışlar mağaza daxilində (In-store) və paket (Takeaway) arasında necə bölünür? 
select location as unvan,
sum(total_spent) as umumi_gelir,
count(transaction_id) as emeliyyat_sayi,
round(avg(total_spent),2),
ROUND(sum(total_spent*100.0/(SELECT sum(total_spent) from cafe_sales_clean)),1)
from cafe_sales_clean
group by location
order by sum(total_spent) DESC;

Sual 5:kafenin gəlirini kim formalaşdırır: çoxlu sayda kiçik əməliyyatlar, 
--yoxsa az sayda böyük əməliyyatlar?
select sum(total_spent) as umumi_gelir,
count(transaction_id) as emeliyyat_sayi,
round(avg(total_spent),2) AS orta_mebleg,
round(sum(total_spent*100.0/(SELECT (sum(total_spent)) from cafe_sales_clean)),2) as pay_faizi,
	CASE
    when total_spent <=8 then 'asagi'
    when total_spent <=15 then 'orta'
    ELSE 'yuksek'
   end as kateqoriya
from cafe_sales_clean
group by kateqoriya;
