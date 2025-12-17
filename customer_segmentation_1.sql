-- customer segmentation 



WITH customer_ltv AS (
	SELECT
		ca.customerkey ,
		ca.cleaned_name ,
		sum(ca.total_net_revenue) AS total_ltv
	FROM
		cohort_analysis ca
	GROUP BY
		ca.customerkey ,
		ca.cleaned_name
)
,
customer_segments AS (
	SELECT
		PERCENTILE_CONT(0.25) WITHIN GROUP(ORDER BY cl.total_ltv) AS ltv_25_percentile,
		PERCENTILE_CONT(0.75) WITHIN GROUP(ORDER BY cl.total_ltv) AS ltv_75_percentile
	FROM
		customer_ltv cl
)

, Segment_values AS (

SELECT
	c.* ,
	CASE
		WHEN c.total_ltv<cs.ltv_25_percentile THEN '1 - Low Value'
		WHEN c.total_ltv <= cs.ltv_75_percentile THEN '2 - Mid Value'
		ELSE '3 - High Value'
	END AS Customer_segment
FROM
		customer_ltv c,
		customer_segments cs
)


,customer_revenue AS (  

SELECT sv.customer_segment,sum(sv.total_ltv) AS total_ltv,count(sv.customerkey) AS customer_count,
sum(sv.total_ltv)/count(sv.customerkey) AS avg_ltv
FROM Segment_values sv
GROUP BY sv.customer_segment 
)


SELECT cr.customer_segment ,(cr.total_ltv/(SELECT sum(ca.total_net_revenue ) FROM cohort_analysis ca ))*100 AS Percent_of_revenue FROM  customer_revenue cr



