Q1)select CT.customer_name 
from   customer_tbl CT,orders_tbl OT
where  CT.customer_city= 'Mumbai' AND OT.quantity>3
AND CT.customer_id=OT.customer_id;

Q2)select PT.product_name
from   product_tbl PT,orders_tbl OT
group by  PT.product_name
LIMIT 3;


Q3)select ST.sales_rep_name,
       count(CT.customer_name)
from   customer_tbl CT,sales_tbl ST,orders_tbl OT
where  CT.customer_id=OT.customer_id AND ST.sales_rep_id=OT.sales_rep_id
GROUP BY ST.sales_rep_name;


Q4)select PT.unit_price*OT.quantity,
       PT.product_name,
	   PT.category
from orders_tbl OT, product_tbl PT
where OT.product_id=PT.product_id AND PT.unit_price*OT.quantity>10000;


Q5)select * from orders_tbl where quantity =0