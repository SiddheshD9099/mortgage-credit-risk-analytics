CREATE DATABASE IF NOT EXISTS crt_26spl1_db
	CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;
    
USE crt_26spl1_db;

CREATE TABLE loans_origination (
    loan_identifier         VARCHAR(20)   NOT NULL,
    reporting_period        INT           NOT NULL,
    reference_pool_number   VARCHAR(15)   NOT NULL,
    amortization_type       VARCHAR(10),
    seller_name             VARCHAR(100),
    property_state          CHAR(2),
    postal_code             VARCHAR(10),
    msa_code                VARCHAR(10),
    first_payment_ym        INT,
    maturity_ym             INT,
    original_loan_term      INT,
    original_interest_rate  DECIMAL(6,3),
    original_upb            DECIMAL(14,2),
    upb_at_issuance         DECIMAL(14,2),
    loan_purpose            CHAR(1),
    channel                 CHAR(1),
    property_type           CHAR(2),
    num_units               INT,
    occupancy_status        CHAR(1),
    num_borrowers           INT,
    first_time_homebuyer    CHAR(1),
    prepayment_penalty_flag CHAR(1),
    classic_fico            INT,
    original_ltv            INT,
    original_cltv           INT,
    original_dti            INT,
    mi_pct                  INT,
    CONSTRAINT pk_loans_origination PRIMARY KEY (loan_identifier)
);

CREATE TABLE loan_performance (
    loan_identifier             VARCHAR(20)   NOT NULL,
    servicer_name               VARCHAR(100),
    loan_age                    INT,
    rem_months_maturity         INT,
    adj_rem_months_maturity     INT,
    current_delinquency_status  INT,
    payment_history             VARCHAR(60),
    current_interest_rate       DECIMAL(6,3),
    current_actual_upb          DECIMAL(14,2),
    current_ib_upb              DECIMAL(14,2),
    removal_upb                 DECIMAL(14,2),
    zero_balance_code           VARCHAR(5),
    zero_balance_eff_ym         INT,
    ddlpi_ym                    INT,
    bankruptcy_flag             CHAR(1),
    foreclosure_date_ym         INT,
    estimated_ltv               INT,
    updated_fico_q1             INT,
    num_modifications           INT,
    cum_mod_costs               DECIMAL(12,2),
    distressed_principal_flag   CHAR(1),
    CONSTRAINT pk_loan_performance PRIMARY KEY (loan_identifier),
    CONSTRAINT fk_perf_orig_loan FOREIGN KEY (loan_identifier)
        REFERENCES loans_origination(loan_identifier)
);

SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';


DROP TABLE IF EXISTS stg_crt_raw;

CREATE TABLE stg_crt_raw (
    c01_period VARCHAR(20),
    c02_ref_pool_num VARCHAR(20),
    c03_loan_identifier VARCHAR(30),
    c04_amortization_type VARCHAR(20),
    c05_seller_name VARCHAR(120),
    c06_property_state VARCHAR(10),
    c07_postal_code VARCHAR(15),
    c08_msa VARCHAR(15),
    c09_first_payment_date VARCHAR(15),
    c10_maturity_date VARCHAR(15),
    c11_orig_loan_term VARCHAR(15),
    c12_orig_interest_rate VARCHAR(20),
    c13_orig_upb VARCHAR(25),
    c14_upb_at_issuance VARCHAR(25),
    c15_loan_purpose VARCHAR(10),
    c16_channel VARCHAR(10),
    c17_property_type VARCHAR(10),
    c18_num_units VARCHAR(10),
    c19_occupancy_status VARCHAR(10),
    c20_num_borrowers VARCHAR(10),
    c21_first_time_homebuyer VARCHAR(10),
    c22_prepayment_penalty VARCHAR(10),
    c23_classic_fico VARCHAR(15),
    c24_orig_ltv VARCHAR(15),
    c25_orig_cltv VARCHAR(15),
    c26_orig_dti VARCHAR(15),
    c27_mi_pct VARCHAR(15),
    c28_upd_credit_score_issuance VARCHAR(15),
    c29_special_elig_program VARCHAR(15),
    c30_mi_type VARCHAR(15),
    c31_filler VARCHAR(20),
    c32_disaster_grace_period VARCHAR(20),
    c33_servicer_name VARCHAR(120),
    c34_loan_age VARCHAR(15),
    c35_rem_months_legal_mat VARCHAR(15),
    c36_adj_rem_months_mat VARCHAR(15),
    c37_curr_delinquency_status VARCHAR(15),
    c38_payment_history VARCHAR(80),
    c39_curr_interest_rate VARCHAR(20),
    c40_curr_actual_upb VARCHAR(25),
    c41_curr_ib_upb VARCHAR(25),
    c42_removal_upb VARCHAR(25),
    c43_zero_balance_code VARCHAR(15),
    c44_zero_balance_eff_date VARCHAR(15),
    c45_defect_settlement_date VARCHAR(15),
    c46_modification_flag VARCHAR(15),
    c47_delinq_due_to_disaster VARCHAR(15),
    c48_ddlpi VARCHAR(15),
    c49_bankruptcy_flag VARCHAR(15),
    c50_date_referred_foreclosure VARCHAR(15),
    c51_net_sales_proceeds VARCHAR(25),
    c52_mi_credit VARCHAR(25),
    c53_taxes_and_insurance VARCHAR(25),
    c54_legal_costs VARCHAR(25),
    c55_maint_pres_costs VARCHAR(25),
    c56_bankruptcy_cramdown_costs VARCHAR(25),
    c57_misc_expenses VARCHAR(25),
    c58_misc_credits VARCHAR(25),
    c59_mi_cancellation_ind VARCHAR(15),
    c60_estimated_ltv VARCHAR(15),
    c61_filler_1 VARCHAR(20),
    c62_upd_credit_score_q1 VARCHAR(15),
    c63_upd_credit_score_q2 VARCHAR(15),
    c64_num_modifications VARCHAR(15),
    c65_mod_program VARCHAR(20),
    c66_mod_type VARCHAR(20),
    c67_mod_first_pmt_date VARCHAR(15),
    c68_mod_dti VARCHAR(15),
    c69_total_capitalized_amt VARCHAR(25),
    c70_int_rate_step_ind VARCHAR(15),
    c71_step1_adj_date VARCHAR(15),
    c72_step1_rate VARCHAR(20),
    c73_step2_adj_date VARCHAR(15),
    c74_step2_rate VARCHAR(20),
    c75_step3_adj_date VARCHAR(15),
    c76_step3_rate VARCHAR(20),
    c77_step4_adj_date VARCHAR(15),
    c78_step4_rate VARCHAR(20),
    c79_step5_adj_date VARCHAR(15),
    c80_step5_rate VARCHAR(20),
    c81_delinq_accrued_int VARCHAR(25),
    c82_curr_period_mod_costs VARCHAR(25),
    c83_upd_credit_score_q3 VARCHAR(15),
    c84_prop_valuation_method VARCHAR(15),
    c85_group_number VARCHAR(15),
    c86_enhanced_relief_refi_ind VARCHAR(15),
    c87_borrower_assistance_plan VARCHAR(15),
    c88_payment_deferral_flag VARCHAR(15),
    c89_distressed_principal_flag VARCHAR(15),
    c90_temp_subsidy_buydown_type VARCHAR(15),
    c91_vantagescore_4 VARCHAR(15),
    c92_actual_loss VARCHAR(25),
    c93_cum_mod_costs VARCHAR(25)
);


LOAD DATA LOCAL INFILE 'C:/Users/siddh/OneDrive/Desktop/Data Analytics/Project/Dataset/26SPL1_20261001_lld.csv'
INTO TABLE stg_crt_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

-- Audit check 1: Must return 45669
SELECT COUNT(*) AS total_loaded_rows FROM stg_crt_raw;

-- Audit check 2: Verify columns aligned properly (seller name shouldn't spill into state!)
SELECT c03_loan_identifier, c05_seller_name, c06_property_state, c13_orig_upb, c93_cum_mod_costs
FROM stg_crt_raw
LIMIT 5;

-- Clean & load loan origination

INSERT INTO loans_origination (
    loan_identifier,
    reporting_period,
    reference_pool_number,
    amortization_type,
    seller_name,
    property_state,
    postal_code,
    msa_code,
    first_payment_ym,
    maturity_ym,
    original_loan_term,
    original_interest_rate,
    original_upb,
    upb_at_issuance,
    loan_purpose,
    channel,
    property_type,
    num_units,
    occupancy_status,
    num_borrowers,
    first_time_homebuyer,
    prepayment_penalty_flag,
    classic_fico,
    original_ltv,
    original_cltv,
    original_dti,
    mi_pct
)
SELECT
    TRIM(c03_loan_identifier),
    CAST(TRIM(c01_period) AS UNSIGNED),
    TRIM(c02_ref_pool_num),
    TRIM(c04_amortization_type),
    TRIM(c05_seller_name),
    TRIM(c06_property_state),
    LPAD(TRIM(c07_postal_code), 3, '0'),
    NULLIF(TRIM(c08_msa), ''),
    CAST(NULLIF(TRIM(c09_first_payment_date), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(c10_maturity_date), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(c11_orig_loan_term), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(c12_orig_interest_rate), '') AS DECIMAL(6,3)),
    CAST(NULLIF(TRIM(c13_orig_upb), '') AS DECIMAL(14,2)),
    CAST(NULLIF(TRIM(c14_upb_at_issuance), '') AS DECIMAL(14,2)),
    TRIM(c15_loan_purpose),
    TRIM(c16_channel),
    TRIM(c17_property_type),
    CAST(NULLIF(TRIM(c18_num_units), '') AS UNSIGNED),
    TRIM(c19_occupancy_status),
    CAST(NULLIF(TRIM(c20_num_borrowers), '') AS UNSIGNED),
    CASE WHEN TRIM(c21_first_time_homebuyer) = '9' THEN NULL ELSE TRIM(c21_first_time_homebuyer) END,
    TRIM(c22_prepayment_penalty),
    CASE WHEN CAST(TRIM(c23_classic_fico) AS UNSIGNED) = 9999 THEN NULL ELSE CAST(TRIM(c23_classic_fico) AS UNSIGNED) END,
    CASE WHEN CAST(TRIM(c24_orig_ltv) AS UNSIGNED) = 999 THEN NULL ELSE CAST(TRIM(c24_orig_ltv) AS UNSIGNED) END,
    CASE WHEN CAST(TRIM(c25_orig_cltv) AS UNSIGNED) = 999 THEN NULL ELSE CAST(TRIM(c25_orig_cltv) AS UNSIGNED) END,
    CASE WHEN CAST(TRIM(c26_orig_dti) AS UNSIGNED) = 999 THEN NULL ELSE CAST(TRIM(c26_orig_dti) AS UNSIGNED) END,
    CAST(NULLIF(TRIM(c27_mi_pct), '') AS UNSIGNED)
FROM stg_crt_raw;

-- clean and load loan performance

INSERT INTO loan_performance (
    loan_identifier,
    servicer_name,
    loan_age,
    rem_months_maturity,
    adj_rem_months_maturity,
    current_delinquency_status,
    payment_history,
    current_interest_rate,
    current_actual_upb,
    current_ib_upb,
    removal_upb,
    zero_balance_code,
    zero_balance_eff_ym,
    ddlpi_ym,
    bankruptcy_flag,
    foreclosure_date_ym,
    estimated_ltv,
    updated_fico_q1,
    num_modifications,
    cum_mod_costs,
    distressed_principal_flag
)
SELECT
    TRIM(c03_loan_identifier),
    TRIM(c33_servicer_name),
    CAST(NULLIF(TRIM(c34_loan_age), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(c35_rem_months_legal_mat), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(c36_adj_rem_months_mat), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(c37_curr_delinquency_status), '') AS UNSIGNED),
    TRIM(c38_payment_history),
    CAST(NULLIF(TRIM(c39_curr_interest_rate), '') AS DECIMAL(6,3)),
    CAST(NULLIF(TRIM(c40_curr_actual_upb), '') AS DECIMAL(14,2)),
    CAST(NULLIF(TRIM(c41_curr_ib_upb), '') AS DECIMAL(14,2)),
    CAST(NULLIF(TRIM(c42_removal_upb), '') AS DECIMAL(14,2)),
    NULLIF(TRIM(c43_zero_balance_code), ''),
    CAST(NULLIF(TRIM(c44_zero_balance_eff_date), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(c48_ddlpi), '') AS UNSIGNED),
    NULLIF(TRIM(c49_bankruptcy_flag), ''),
    CAST(NULLIF(TRIM(c50_date_referred_foreclosure), '') AS UNSIGNED),
    CASE WHEN CAST(NULLIF(TRIM(c60_estimated_ltv), '') AS UNSIGNED) = 999 THEN NULL ELSE CAST(TRIM(c60_estimated_ltv) AS UNSIGNED) END,
    CASE WHEN CAST(NULLIF(TRIM(c62_upd_credit_score_q1), '') AS UNSIGNED) = 9999 THEN NULL ELSE CAST(TRIM(c62_upd_credit_score_q1) AS UNSIGNED) END,
    CAST(NULLIF(TRIM(c64_num_modifications), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(c93_cum_mod_costs), '') AS DECIMAL(12,2)),
    NULLIF(TRIM(c89_distressed_principal_flag), '')
FROM stg_crt_raw;

-- Data Manipulation

ALTER TABLE loans_origination
    ADD COLUMN first_payment_date DATE AFTER first_payment_ym,
    ADD COLUMN maturity_date DATE AFTER maturity_ym,
    ADD COLUMN loan_purpose_desc VARCHAR(25) AFTER loan_purpose,
    ADD COLUMN channel_desc VARCHAR(20) AFTER channel;

SET SQL_SAFE_UPDATES = 0;

UPDATE loans_origination
SET
    first_payment_date = STR_TO_DATE(CONCAT(first_payment_ym, '01'), '%Y%m%d'),
    maturity_date      = STR_TO_DATE(CONCAT(maturity_ym, '01'), '%Y%m%d'),
    loan_purpose_desc  = CASE loan_purpose
                            WHEN 'P' THEN 'Purchase'
                            WHEN 'C' THEN 'Cash-Out Refi'
                            WHEN 'N' THEN 'No Cash-Out Refi'
                            ELSE 'Unknown'
                         END,
    channel_desc       = CASE channel
                            WHEN 'R' THEN 'Retail'
                            WHEN 'B' THEN 'Broker'
                            WHEN 'C' THEN 'Correspondent'
                            ELSE 'Unknown'
                         END;

SET SQL_SAFE_UPDATES = 1;

-- verification check 

SELECT 
    (SELECT COUNT(*) FROM loans_origination) AS orig_count,
    (SELECT COUNT(*) FROM loan_performance) AS perf_count;

SELECT 
    MIN(classic_fico) AS min_fico,
    MAX(classic_fico) AS max_fico,
    ROUND(AVG(classic_fico), 1) AS avg_fico,
    SUM(CASE WHEN classic_fico IS NULL THEN 1 ELSE 0 END) AS null_fico_count
FROM loans_origination;

-- Find top 5 properties

SELECT
    property_state,
    COUNT(*) AS sub_720_loan_count,
    ROUND(SUM(original_upb), 2) AS total_orig_upb,
    ROUND(AVG(original_ltv), 2) AS avg_orig_ltv
FROM loans_origination
WHERE classic_fico IS NOT NULL
  AND classic_fico < 720
GROUP BY property_state
HAVING COUNT(*) >= 200
ORDER BY total_orig_upb DESC
LIMIT 5;

-- compare delinquency exposure

SELECT
    o.channel_desc,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN p.current_delinquency_status > 0 THEN 1 ELSE 0 END) AS delinquent_loans,
    ROUND(
        100.0 * SUM(CASE WHEN p.current_delinquency_status > 0 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS delinquency_rate_pct,
    ROUND(SUM(p.current_actual_upb), 2) AS total_current_upb
FROM loans_origination o
INNER JOIN loan_performance p
    ON o.loan_identifier = p.loan_identifier
GROUP BY o.channel_desc
ORDER BY delinquency_rate_pct DESC;


-- 

WITH performance_summary AS (
    SELECT
        loan_identifier,
        MAX(zero_balance_code) AS zero_balance_code
    FROM loan_performance
    GROUP BY loan_identifier
)
SELECT
    lo.loan_purpose_desc,
    COUNT(lo.loan_identifier) AS total_loans,
    ROUND(AVG(lo.original_interest_rate), 3) AS avg_original_interest_rate,
    COUNT(ps.zero_balance_code) AS paid_off_or_removed_loans
FROM loans_origination lo
LEFT JOIN performance_summary ps
    ON lo.loan_identifier = ps.loan_identifier
GROUP BY lo.loan_purpose_desc
ORDER BY total_loans DESC;


-- 

SELECT
    o.loan_identifier,
    o.seller_name,
    o.property_state,
    o.classic_fico,
    o.original_ltv,
    o.original_interest_rate,
    (SELECT ROUND(AVG(original_interest_rate), 3) FROM loans_origination) AS pool_avg_rate,
    p.current_delinquency_status,
    p.current_actual_upb
FROM loans_origination o
INNER JOIN loan_performance p
    ON o.loan_identifier = p.loan_identifier
WHERE o.original_interest_rate > (
    SELECT AVG(original_interest_rate)
    FROM loans_origination
)
  AND p.current_delinquency_status >= 2
ORDER BY p.current_delinquency_status DESC, p.current_actual_upb DESC
LIMIT 15;

-- 

WITH seller_channel_stats AS (
    SELECT
        channel_desc,
        seller_name,
        COUNT(*) AS loan_count,
        ROUND(SUM(original_upb), 2) AS total_upb
    FROM loans_origination
    GROUP BY channel_desc, seller_name
),
ranked_sellers AS (
    SELECT
        channel_desc,
        seller_name,
        loan_count,
        total_upb,
        DENSE_RANK() OVER (
            PARTITION BY channel_desc
            ORDER BY total_upb DESC
        ) AS channel_rank,
        ROUND(
            100.0 * total_upb / SUM(total_upb) OVER (PARTITION BY channel_desc),
            2
        ) AS pct_of_channel_upb
    FROM seller_channel_stats
)
SELECT *
FROM ranked_sellers
WHERE channel_rank <= 3
ORDER BY channel_desc, channel_rank;

-- 

WITH state_delinquency AS (
    SELECT
        o.property_state,
        COUNT(*) AS total_loans,
        SUM(CASE WHEN p.current_delinquency_status > 0 THEN 1 ELSE 0 END) AS delinquent_loans,
        ROUND(
            100.0 * SUM(CASE WHEN p.current_delinquency_status > 0 THEN 1 ELSE 0 END) / COUNT(*),
            2
        ) AS delinquency_rate_pct
    FROM loans_origination AS o
    JOIN loan_performance AS p
        ON o.loan_identifier = p.loan_identifier
    GROUP BY o.property_state
    HAVING COUNT(*) >= 500
),
ranked_states AS (
    SELECT
        property_state,
        total_loans,
        delinquent_loans,
        delinquency_rate_pct,
        DENSE_RANK() OVER (ORDER BY delinquency_rate_pct DESC) AS delinquency_rank
    FROM state_delinquency
)
SELECT
    property_state,
    total_loans,
    delinquent_loans,
    delinquency_rate_pct,
    delinquency_rank
FROM ranked_states
WHERE delinquency_rank <= 5
ORDER BY delinquency_rank ASC, property_state ASC;


-- credit risk matrix

WITH risk_segmented AS (
    SELECT
        o.loan_identifier,
        CASE
            WHEN o.classic_fico < 680 THEN '1. Sub-680 (Near-Prime)'
            WHEN o.classic_fico BETWEEN 680 AND 719 THEN '2. 680-719 (Moderate)'
            WHEN o.classic_fico BETWEEN 720 AND 759 THEN '3. 720-759 (Prime)'
            ELSE '4. 760+ (Super-Prime)'
        END AS fico_tier,
        CASE
            WHEN o.original_ltv <= 70 THEN 'Low LTV (<=70%)'
            WHEN o.original_ltv BETWEEN 71 AND 75 THEN 'Mid LTV (71-75%)'
            ELSE 'High LTV (76-80%)'
        END AS ltv_bucket,
        p.current_delinquency_status,
        p.current_actual_upb
    FROM loans_origination o
    INNER JOIN loan_performance p
        ON o.loan_identifier = p.loan_identifier
    WHERE o.classic_fico IS NOT NULL
      AND o.original_ltv IS NOT NULL
)
SELECT
    fico_tier,
    ltv_bucket,
    COUNT(*) AS total_loans,
    ROUND(SUM(current_actual_upb) / 1000000, 2) AS current_upb_millions,
    SUM(CASE WHEN current_delinquency_status > 0 THEN 1 ELSE 0 END) AS delinquent_loans,
    ROUND(
        100.0 * SUM(CASE WHEN current_delinquency_status > 0 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS delinquency_rate_pct
FROM risk_segmented
GROUP BY fico_tier, ltv_bucket
ORDER BY fico_tier, ltv_bucket;

-- credit score migration

SELECT
    CASE
        WHEN p.current_delinquency_status = 0 THEN 'Current (0 DPD)'
        WHEN p.current_delinquency_status = 1 THEN '30 Days Delinquent'
        ELSE '60+ Days Delinquent'
    END AS loan_status_group,
    COUNT(*) AS loan_count,
    ROUND(AVG(o.classic_fico), 1) AS avg_orig_fico,
    ROUND(AVG(p.updated_fico_q1), 1) AS avg_current_fico,
    ROUND(AVG(CAST(p.updated_fico_q1 AS SIGNED) - CAST(o.classic_fico AS SIGNED)), 1) AS avg_fico_change
FROM loans_origination o
INNER JOIN loan_performance p
    ON o.loan_identifier = p.loan_identifier
WHERE o.classic_fico IS NOT NULL
  AND p.updated_fico_q1 IS NOT NULL
GROUP BY loan_status_group
ORDER BY avg_fico_change DESC;

-- 

WITH servicer_metrics AS (
    SELECT
        p.servicer_name,
        COUNT(*) AS total_loans,
        ROUND(SUM(p.current_actual_upb) / 1000000, 2) AS total_current_upb_millions,
        SUM(
            CASE
                WHEN p.current_delinquency_status > 0 THEN 1
                ELSE 0
            END
        ) AS delinquent_loans,
        ROUND(
            SUM(
                CASE
                    WHEN p.current_delinquency_status > 0 THEN 1.0
                    ELSE 0.0
                END
            ) * 100.0 / NULLIF(COUNT(*), 0),
            2
        ) AS delinquency_rate_pct
    FROM loan_performance AS p
    INNER JOIN loans_origination AS o
        ON p.loan_identifier = o.loan_identifier
    GROUP BY
        p.servicer_name
    HAVING
        COUNT(*) >= 500
)
SELECT
    servicer_name,
    total_loans,
    total_current_upb_millions,
    delinquent_loans,
    delinquency_rate_pct,
    DENSE_RANK() OVER (ORDER BY delinquency_rate_pct DESC) AS servicer_risk_rank
FROM servicer_metrics
ORDER BY
    servicer_risk_rank ASC,
    delinquency_rate_pct DESC,
    servicer_name ASC;