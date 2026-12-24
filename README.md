# Maven-Fuzzy-Factory-Churn-Analysis

Customer churn and retention analysis using PostgreSQL and Tableau Public.

![Dashboard Preview](dashboard_preview.png)
**Interactive Dashboard** [View on Tableau Public](https://public.tableau.com/views/ToystoreE-commerceproject/GrossProfitFirst-TimeVsRepeat?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)


## Project Overview
An end-to-end customer retention analysis using e-commerce order data from Fuzzy Factory (32,213 orders). The goal was to measure repeat purchase behaviours, understand how long customers take to return and compare gross profit between first-time and repeat buyers.

## Tools Used
* **PostgreSQL** - Data extraction, cleaning, and feature engineering (`customer_churn_retention.sql`)
* **Tableau Public** - Interactive dashboard design and visual storytelling


## Insights and Recommendations
* **Higher Profitability on Repeat Orders:** Repeat orders generate an average gross profit of **$39.03**, compared to **$37.61** for first-time orders (**+$1.42** or **~3.8% more profit** per order). Retaining existing buyers directly lifts margin.
* **The 0–60 Day Re-Engagement Window:** Most repeat purchases happen within the first **60 days** of the initial order (with the tallest clusters peaking near **80 orders** early on), dropping off sharply after the **9th Week**. Automated follow-up emails and loyalty offers should be timed within this first 30–60 day window.
* **Steady Growth in Repeat Rate:** Monthly repeat purchase rates climbed steadily from launch in 2012 to a **~2.5%–3.0%** range in 2014. *(Note: The sharp drop in February 2015 is expected within the data because the most recent cohort had less time to place a second order before the dataset ended.)*
