
WITH cohort AS (
SELECT
	ca.cohort_year ,
	-- how many unique customers are there in each cohort 
	count(DISTINCT ca.customerkey ) AS total_customers,
	-- total revenue genrated by this cohort customers 
	sum(ca.total_net_revenue) AS total_revenue,
	-- calculating LTV for each Cohort Year
	sum(ca.total_net_revenue)/count(DISTINCT ca.customerkey ) AS customer_revenue
	
FROM
	cohort_analysis ca
	WHERE ca.orderdate =ca.first_purchase_date 
GROUP BY
	ca.cohort_year
	)
	
	SELECT c.cohort_year ,c.customer_revenue  FROM cohort c