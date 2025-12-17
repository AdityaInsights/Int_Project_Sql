-- Customer Retension 



WITH customer_last_purchase AS (
	SELECT
		ca.customerkey ,
		ca.orderdate ,
		ca.first_purchase_date,
		ROW_NUMBER() OVER (
			PARTITION BY ca.customerkey
		ORDER BY
			ca.orderdate DESC
		) AS rn,
		ca.cohort_year 
	FROM
		cohort_analysis ca
)

, churned_customer AS ( 
SELECT
	cp.customerkey ,
	cp.orderdate AS last_purchase_date,
	CASE 
		WHEN cp.orderdate < (
			SELECT
				max(s.orderdate)
			FROM
				sales s
		) - INTERVAL '6 months' THEN 'Churned'
		ELSE 'Active'
	END AS customer_status,
	cp.cohort_year 
FROM
	customer_last_purchase cp
WHERE
	cp.rn = 1
	AND

	cp.first_purchase_date<(
		SELECT
			max(s.orderdate)
		FROM
			sales s
	) - INTERVAL '6 months'
)


-- title :- pie chart for churned rate 
-- normal churned rate less then 5%
--SELECT
--	cc.customer_status ,
--	count(cc.customerkey) AS num_of_customers,
	--sum(count(cc.customerkey)) OVER () AS total_customers,
	--round(count(cc.customerkey)/sum(count(cc.customerkey)) OVER (),2) AS status_percentage
--FROM
	--churned_customer cc
--GROUP BY
--cc.customer_status ;
-- calculating churned rate for every cohort year 
, churned_percentage AS (
SELECT
    cc.cohort_year ,
	cc.customer_status ,
	count(cc.customerkey) AS num_of_customers,
	sum(count(cc.customerkey)) OVER (PARTITION BY cc.cohort_year) AS total_customers,
	round(count(cc.customerkey)/sum(count(cc.customerkey)) OVER (PARTITION BY cc.cohort_year),2) AS status_percentage
FROM
	churned_customer cc
GROUP BY

	cc.cohort_year,cc.customer_status
	)
	
	SELECT cp.cohort_year ,cp.customer_status ,cp.status_percentage  FROM churned_percentage cp