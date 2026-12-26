-- Zandora GmbH: SQL analysis
-- Fictional company, synthetic data

USE zandora;

-- 1. How many customers came from each channel?
SELECT channels.channel_name, COUNT(customers.customer_id) AS customer_count
FROM customers
JOIN channels ON customers.channel_id = channels.channel_id
GROUP BY channels.channel_name;

-- 2. How many active customers do we have in total?
SELECT COUNT(customer_id) AS active_customers
FROM subscriptions
WHERE end_month IS NULL;

-- 3. How many active customers are on each plan?
SELECT plans.plan_name, COUNT(subscriptions.customer_id) AS active_customers
FROM subscriptions
JOIN plans ON subscriptions.plan_id = plans.plan_id
WHERE subscriptions.end_month IS NULL
GROUP BY plans.plan_name;

-- 4. What is our monthly recurring revenue (MRR) from each plan?
SELECT plans.plan_name, SUM(plans.monthly_price) AS mrr
FROM subscriptions
JOIN plans ON subscriptions.plan_id = plans.plan_id
WHERE subscriptions.end_month IS NULL
GROUP BY plans.plan_name;

-- 5. Check: does total MRR agree with December 2026 revenue in the P&L?
SELECT amount AS december_revenue
FROM financials
WHERE month = '2026-12-01'
  AND scenario = 'Actual'
  AND account = 'revenue';