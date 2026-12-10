# E-commerce Sales Analysis (SQL Server)

A small sample project: a three-table e-commerce database and four business questions answered with SQL.

## Tables
- `customers`: name, city, sign-up date
- `products`: name, category, price
- `orders`: customer, product, quantity, order date

## Questions and results
| Question | Answer |
|---|---|
| Which customer has spent the most? | Ahmet Yılmaz (28,000 TRY) |
| Which category earns the most? | Electronics (29,500 TRY of 36,100 TRY) |
| Which products sell the most units? | Backpack and Wireless Headphones (3 each) |
| Which city brings in the most revenue? | Izmir (29,500 TRY) |

## How to run
1. Run `seed_data.sql` to create the database and add the sample data.
2. Run `analysis.sql`.

## Notes
- The data is a small, made-up sample (4 customers, 4 products, 5 orders), so the results only demonstrate the queries.
- Revenue uses the current product price, because orders do not store the price at the time of sale.
