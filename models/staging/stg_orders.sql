select 
--from raw_orders
{{ dbt_utils.generate_surrogate_key(['o.orderid', 'c.customerid','p.productid']) }} as sk_orders,
O.orderid,
O.orderdate,
O.shipdate,
O.shipmode,
O.ordersellingprice-O.ordercostprice as orderprofit,
O.ordersellingprice,
O.ordercostprice,
--from raw_customers
C.customerid,
C.customername,
C.segment,
C.country,
--from raw_products
p.category,
p.productid,
p.productname,
p.subcategory,
{{ markup('ordersellingprice','ordercostprice')}} as markup,
d.delivery_item
from {{ ref('raw_orders') }} as O
left join {{ ref('raw_customers') }} as C
on O.customerid=C.customerid
left join {{ ref('raw_products') }} as p
on O.productid=p.productid
left join {{ ref('delivery_team') }} as d
on O.shipmode=d.shipmode