{{ config(severity='warn') }}
-- Visibility, not a gate: a deal whose Active Product Snapshot at Won is missing from dim_member_tier_map
-- lands in tier_of_origin_column = 'UNMAPPED', and Cash by Pipeline Type silently drops that cash from
-- the Acc / MM / Long Term columns (the Total stays right, the three tiers stop adding up to it).
-- Returns each affected deal so the value can be added to seeds/dim_member_tier_map.csv.
SELECT
    deal_id,
    active_product_snapshot_at_won,
    SUM(cash_amount) AS cash_amount
FROM {{ ref('fct_renewal_cash') }}
WHERE tier_of_origin_column = 'UNMAPPED'
GROUP BY deal_id, active_product_snapshot_at_won
