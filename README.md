# SQL - Sales Analysis 

## Overview 
Analysis of customer behavior, retention, and lifetime value for an e-commerce company to improve customer retention and maximize revenue.

## Technical Details

1. **Database:** PostgreSQL
2. **Analysis Tools:** PostgreSQL, Dbeaver 
3. **Visualization:** ChatGPT

## Business Questions 
1. **Customer Segmentation**: Who are our most valuable customers ?
2. **Cohort Analysis**: How do different customer groups generate revenue?
3. **Retention Analysis**: Which customers haven't purchased recently?

## Cleaning of data 

**Query_0**: [create_view_1.sql](/create_view_0.sql)

- Aggregated sales and customer data into revenue metrics
- Calculated first purchase dates for cohort analysis
- Created view combining transactions and customer details 

## Analysis 

1. ## Customer Segmentation

**Query_1**: [customer_segmentation_1.sql](/customer_segmentation_1.sql)

- Categorized customers based on total lifetime value (LTV)
- Assigned customers to High, Mid, and Low-value segments
- Calculated key metrics like total revenue

#### Visualization:

!['Customer_Segmentation'](/img/customer_segmentation_total_ltv_pie.png)

#### Key Findings:

- High-value segment (25% of customers) drives 66% of revenue ($135.4M)
- Mid-value segment (50% of customers) generates 32% of revenue ($66.6M)
- Low-value segment (25% of customers) accounts for 2% of revenue ($4.3M)

#### Business Insights:

- **High-Value (66% revenue)**: Offer premium membership program to 12,372 VIP customers, as losing one customer significantly impacts revenue

- **Mid-Value (32% revenue):** Create upgrade paths through personalized promotions, with potential $66.6M → $135.4M revenue opportunity

- **Low-Value (2% revenue):** Design re-engagement campaigns and price-sensitive promotions to increase purchase frequency


2. ## Customer Revenue by Cohort

**Query_2**: [Cohort_Analysis_2.sql](/Cohort_Analysis_2.sql)

- Tracked revenue and customer count per cohorts
- Cohorts were grouped by year of first purchase
- Analyzed customer revenue at a cohort level


#### Visualization:

Customer Revenue by Cohort - First Purchase Date

!['Customer Revenue by Cohort'](/img/cohort_ltv_column_chart_with_trendline.png)


#### Key Findings:

- Customer revenue is declining, older cohorts (2016-2018) spent ~$2,800+, while 2024 cohort spending dropped to ~$1,970.

#### Business Insights:

- Boost retention & re-engagement by targeting recent cohorts (2022-2024) with personalized offers to prevent churn.

- Stabilize revenue fluctuations and introduce loyalty programs or subscriptions to ensure consistent spending.


3. ## Customer Retention

**Query_3**: [customer_retention_3.sql](/customer_retention_3.sql)

- Identified customers at risk of churning
- Analyzed last purchase patterns
- Calculated customer-specific metrics


#### Visualization:



!['total_customer_retention_churn_by_cohort_year'](/img/total_customer_retention_churn_by_cohort_year.png)


#### Key Findings:

- Cohort churn stabilizes at ~90% after 2-3 years, indicating a predictable long-term retention pattern.
- Newer cohorts (2022-2023) show similar churn trajectories, signaling that without intervention, future cohorts will follow the same pattern.

#### Business Insights:

- Strengthen early engagement strategies to target the first 1-2 years with onboarding incentives, loyalty rewards, and personalized offers to improve long-term retention.

- Stabilize revenue fluctuations and introduce loyalty programs or subscriptions to ensure consistent spending.

- Re-engage high-value churned customers by focusing on targeted win-back campaigns rather than broad retention efforts, as reactivating valuable users may yield higher ROI.


## Strategic Recommendations

1. ### Customer Value Optimization (Customer Segmentation) 

- Launch VIP program for 12,372 high-value customers (66% revenue)
- Create personalized upgrade paths for mid-value segment ($66.6M → $135.4M opportunity)
- Design price-sensitive promotions for low-value segment to increase purchase frequency

2. ### Cohort Performance Strategy (Customer Revenue by Cohort) 

- Target 2022-2024 cohorts with personalized re-engagement offers
- Implement loyalty/subscription programs to stabilize revenue fluctuations

3. ### Retention & Churn Prevention (Customer Retention)

- Strengthen first 1-2 year engagement with onboarding incentives and loyalty rewards 
- Implement proactive intervention system for at-risk customers before they lapse





