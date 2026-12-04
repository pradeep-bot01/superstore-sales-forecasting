
SELECT ROUND(SUM(sales),0) AS total_sales,
       ROUND(SUM(profit),0) AS total_profit,
       ROUND(SUM(profit)*100.0/SUM(sales),1) AS margin_pct,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales)/COUNT(DISTINCT order_id),0) AS avg_order_value
FROM orders;

SELECT category, sub_category, ROUND(SUM(sales),0) AS sales,
       ROUND(SUM(profit),0) AS profit
FROM orders GROUP BY category, sub_category ORDER BY profit;

SELECT region, ROUND(SUM(sales),0) AS sales, ROUND(SUM(profit),0) AS profit,
       ROUND(AVG(discount),2) AS avg_discount
FROM orders GROUP BY region ORDER BY profit DESC;