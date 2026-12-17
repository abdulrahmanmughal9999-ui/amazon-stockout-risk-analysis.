# Stockout Risk Analysis — AdventureWorks

## Business question
Which products are at the highest risk of running out of stock, based on
order frequency relative to current inventory — and what should be done
about the top risk cases?

## Approach
- Calculated total orders and quantity ordered per product
  (Sales.SalesOrderDetail)
- Calculated total remaining inventory per product
  (Production.ProductInventory)
- Computed a StockoutRisk ratio: total quantity ordered ÷ inventory remaining
- Excluded 56 products with no inventory record in this dataset
  (untracked, not a true stockout signal)
- Ranked products by StockoutRisk, descending

## Findings

| Product ID | Orders | Qty Ordered | Inventory | StockoutRisk |
|------------|--------|-------------|-----------|--------------|
| 877        | 1,327  | 3,319       | 36        | 92.19        |
| 883        | 805    | 2,848       | 36        | 79.11        |
| 854        | 441    | 2,123       | 36        | 58.97        |
| 884        | 904    | 3,864       | 72        | 53.67        |

## Recommendation
Product 877 carries the highest stockout risk in the dataset — 1,327
separate orders against only 36 units remaining — and should be reordered
immediately. Product 883 is a close second (805 orders, same 36-unit stock
level) and should be prioritized alongside it in the next reorder cycle.

Product 854 is also clearly high-risk, but notably, the gap between it and
the 4th-ranked product (884) is far smaller than the gap separating the
top 2 from the rest. This suggests products 877, 883, 854, and 884 form a
genuine risk cluster rather than a clean top-3 — 884 is a near-miss worth
monitoring alongside the top 3, not a clear cutoff.
