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
select 
	location as unvan,
	sum(total_spent) as umumi_gelir,
    count(*) as say,
    round(sum(total_spent)*100/(select sum(total_spent) from cafe_sales),2) as pay_faizi
from cafe_sales
group by location

sual 5. Hansı aylarda gəlir aylıq gəlirlərin ortasından yuxarıdır?
-- Üsul: CTE + subquery + CASE WHEN
with yekun as(select 
	substr(transaction_date,4,2) as ay,
	sum(total_spent) as umumi_gelir
from cafe_sales
WHERE length(transaction_date) = 8
group by 
	substr(transaction_date,4,2))
select ay,umumi_gelir,
	CASE
    	when umumi_gelir>(select avg(umumi_gelir) from yekun) then 'yuxari'
        else 'asagi'
        end kateqoriya
 from yekun
6. Əməliyyatları məbləğinə görə qruplara bölün və hər qrupun
-- sayını, gəlirini və ümumi gəlirdəki payını göstərin.
-- Üsul: CTE + CASE WHEN + subquery
with temiz as (SELECT CAST(REPLACE(NULLIF(total_spent, ''), ',', '.') AS REAL) AS mebleg
    FROM cafe_sales),

 yekun AS(select mebleg,
	CASE
    	when mebleg is null or mebleg='' then 'Namelum'
    	when mebleg>7 then 'yuksek'
        when mebleg>3 then 'orta'
        ELSE 'asagi'
        end kateqoriya
from temiz)
select kateqoriya,
count(*) as say,
sum (mebleg) as cem,
round(sum(mebleg)*100/(select sum(mebleg) from yekun),2) as pay_faizi
from yekun
group by kateqoriya
