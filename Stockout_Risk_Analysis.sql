with Product_Demand as (
    select ProductID,
           count(distinct SalesOrderID) as order_no,
           sum(OrderQty) as Total_Qty
    from Sales.SalesOrderDetail
    group by ProductID
),
elite as (
    select d.ProductID,
           d.Total_Qty, d.order_no,
           sum(e.Quantity) as Total_Qtye
    from Product_Demand d
    left join Production.ProductInventory e
        on d.ProductID = e.ProductID
    group by d.ProductID, d.Total_Qty, d.order_no
)
select *
from (
    select *,
           CAST(Total_Qty as FLOAT) / NULLIF(Total_Qtye, 0) as StockoutRisk
    from elite
    where Total_Qtye is not null
) risk
order by StockoutRisk desc
offset 0 rows fetch next 10 rows only;