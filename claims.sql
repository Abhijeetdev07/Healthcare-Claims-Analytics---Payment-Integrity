create database healthcare_claims;
use healthcare_claims;

select count(*) from patients;
select count(*) from claims;
select count(*) from providers;

select * from patients;
select * from claims;
select * from providers;

select count(*) from patients where state = 'unknown';

-- UPDATE patients SET state = 'unknown' WHERE state IS NULL;


UPDATE claims
SET denial_reason = 'Unknown'
WHERE denial_reason IS NULL;


-- Q 1 >> how many claims exist for each status

select claim_status, count(*) from claims group by claim_status;

-- Q2 >> What is the overall claim status distribution?

 SELECT
    claim_status,
    COUNT(*) AS total_claims,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM claims),
        2
    ) AS percentage
FROM claims
GROUP BY claim_status
ORDER BY total_claims DESC; 

-- Question 10 — Top 10 Providers by Number of Claims

SELECT
    p.provider_name,
    COUNT(c.claim_id) AS total_claims
FROM claims c
JOIN providers p
    ON c.provider_id = p.provider_id
GROUP BY p.provider_id, p.provider_name
ORDER BY total_claims DESC
LIMIT 10;



-- Q3 >> Which claim type has the highest denial rate?

SELECT
    claim_type,
    COUNT(*) AS total_claims,
    SUM(CASE
        WHEN claim_status = 'Denied' THEN 1
        ELSE 0
    END) AS denied_claims,
    ROUND(
        SUM(CASE
            WHEN claim_status = 'Denied' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS denial_rate
FROM claims
GROUP BY claim_type
ORDER BY denial_rate DESC;



-- Q4 >> Which reasons contribute most to claim denials

SELECT
    denial_reason,
    COUNT(*) AS total_denied_claims,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM claims
         WHERE claim_status = 'Denied'),
        2
    ) AS denial_percentage
FROM claims
WHERE claim_status = 'Denied'
GROUP BY denial_reason
ORDER BY total_denied_claims DESC;


-- Are out-of-network providers associated with higher claim denial rates?

SELECT
    p.network_status,
    COUNT(c.claim_id) AS total_claims,
    SUM(CASE
        WHEN c.claim_status = 'Denied' THEN 1
        ELSE 0
    END) AS denied_claims,
    ROUND(
        SUM(CASE
            WHEN c.claim_status = 'Denied' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(c.claim_id),
        2
    ) AS denial_rate
FROM claims c
JOIN providers p
    ON c.provider_id = p.provider_id
GROUP BY p.network_status
ORDER BY denial_rate DESC;


-- Q Which medical specialty has the highest claim denial rate?

SELECT
    p.specialty,
    COUNT(c.claim_id) AS total_claims,
    SUM(CASE
        WHEN c.claim_status = 'Denied' THEN 1
        ELSE 0
    END) AS denied_claims,
    ROUND(
        SUM(CASE
            WHEN c.claim_status = 'Denied' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(c.claim_id),
        2
    ) AS denial_rate
FROM claims c
JOIN providers p
    ON c.provider_id = p.provider_id
GROUP BY p.specialty
ORDER BY denial_rate DESC;


-- Which patient state has the highest claim denial rate?

SELECT
    p.state,
    COUNT(c.claim_id) AS total_claims,
    SUM(CASE
        WHEN c.claim_status = 'Denied' THEN 1
        ELSE 0
    END) AS denied_claims,
    ROUND(
        SUM(CASE
            WHEN c.claim_status = 'Denied' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(c.claim_id),
        2
    ) AS denial_rate
FROM claims c
JOIN patients p
    ON c.patient_id = p.patient_id
GROUP BY p.state
ORDER BY denial_rate DESC;


-- How many days does it take to process claims, on average, by claim status?

SELECT
    claim_status,
    COUNT(*) AS total_claims,
    ROUND(AVG(DATEDIFF(
        processed_date,
        submission_date
    )), 2) AS avg_processing_days
FROM claims
WHERE processed_date IS NOT NULL
GROUP BY claim_status
ORDER BY avg_processing_days DESC;


-- How many claims take more than 30 days to process?

SELECT
    COUNT(*) AS delayed_claims,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM claims
         WHERE processed_date IS NOT NULL),
        2
    ) AS delayed_percentage
FROM claims
WHERE processed_date IS NOT NULL
AND DATEDIFF(processed_date, submission_date) > 30;


-- Total Paid Amount by Claim Type

select 
  claim_type, round(sum(paid_amount),2) as amount 
     from claims where claim_status = 'Paid'
      group by claim_type
      order by amount desc;
      
      
update claims set denial_reason = 'Not Applicable' where denial_reason is null;

select denial_reason ,count(*) from claims group by denial_reason;
      
select count(*) from patients where state is null;