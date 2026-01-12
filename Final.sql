# 1
SELECT 
c.Id_client,
AVG(t.Sum_payment) AS avg_check,
SUM(t.Sum_payment)/12 AS avg_monthly_sum,
COUNT(*) AS total_ops 
FROM customers_transactions.transactions t 
JOIN customers_transactions.customers c
 ON c.Id_client = t.ID_client
WHERE t.date_new >= '2015-06-01' AND t.date_new < '2016-06-01'
GROUP BY c.Id_client 
HAVING COUNT(DISTINCT DATE_FORMAT(t.date_new, '%Y-%m')) = 12
ORDER BY c.Id_client;

# 2
SELECT
 DATE_FORMAT(t.date_new, '%Y-%m') AS ym,
 AVG(t.Sum_payment) AS avg_check_month,
 COUNT(*) AS ops_month,
 COUNT(DISTINCT t.ID_client) AS clients_month,
 COUNT(*) / (SELECT COUNT(*) 
 FROM customers_transactions.transactions
 WHERE date_new >= '2015-06-01' AND date_new < '2016-06-01') AS share_ops_year, 
 SUM(t.Sum_payment) / (SELECT SUM(Sum_payment) 
 FROM customers_transactions.transactions 
 WHERE date_new >= '2015-06-01' AND date_new < '2016-06-01') AS share_sum_year
 FROM customers_transactions.transactions t
 WHERE t.date_new >= '2015-06-01' AND t.date_new < '2016-06-01' 
 GROUP BY ym 
 ORDER BY ym;

# 3 
SELECT
 CASE
 WHEN c.AGE IS NULL THEN 'NA'
 ELSE CONCAT(FLOOR(c.AGE/10)*10, '-', FLOOR(c.AGE/10)*10+9)
 END AS age_group, 
 SUM(t.Sum_payment) AS total_sum,
 COUNT(*) AS total_ops
 FROM customers_transactions.transactions t
 JOIN customers_transactions.customers c 
 ON c.Id_client = t.ID_client 
 WHERE t.date_new >= '2015-06-01' AND t.date_new < '2016-06-01'
 GROUP BY age_group
 ORDER BY age_group;
 
 # 4 
 SELECT 
 CASE
 WHEN c.AGE IS NULL THEN 'NA'
 ELSE CONCAT(FLOOR(c.AGE/10)*10, '-', FLOOR(c.AGE/10)*10+9)
 END AS age_group,
 QUARTER(t.date_new) AS qtr,
 AVG(t.Sum_payment) AS avg_sum_qtr, 
 COUNT(*) AS ops_qtr, 
 COUNT(*) / ( SELECT COUNT(*)
 FROM customers_transactions.transactions tt 
 WHERE QUARTER(tt.date_new) = QUARTER(t.date_new)
 AND tt.date_new >= '2015-06-01' AND tt.date_new < '2016-06-01' ) 
 AS share_ops_qtr 
 FROM customers_transactions.transactions t 
 JOIN customers_transactions.customers c 
 ON c.Id_client = t.ID_client 
 WHERE t.date_new >= '2015-06-01' AND t.date_new < '2016-06-01' 
 GROUP BY age_group, qtr
 ORDER BY age_group, qtr;
 

 
 
 
 
 
 
 
 
 
 
 
 
 













