-- ============================================================================
-- Project: Email Outreach & Multi-Step Follow-Up Analytics
-- Database: PostgreSQL
-- Author: Naimul Alam
-- ============================================================================

-- 1. Campaign Sequence & Touchpoint Performance View
CREATE OR REPLACE VIEW vw_outreach_sequence_metrics AS
SELECT
    c.campaign_id,
    c.campaign_name,
    c.target_region,
    e.sequence_step,
    COUNT(e.email_id) AS emails_sent,
    SUM(CASE WHEN e.bounced = FALSE THEN 1 ELSE 0 END) AS delivered_count,
    SUM(CASE WHEN e.replied = TRUE THEN 1 ELSE 0 END) AS total_replies,
    SUM(CASE WHEN e.reply_sentiment = 'Positive' THEN 1 ELSE 0 END) AS positive_replies,
    ROUND(
        100.0 * SUM(CASE WHEN e.replied = TRUE THEN 1 ELSE 0 END) /
        NULLIF(SUM(CASE WHEN e.bounced = FALSE THEN 1 ELSE 0 END), 0),
        2
    ) AS reply_rate_pct,
    ROUND(
        100.0 * SUM(CASE WHEN e.bounced = TRUE THEN 1 ELSE 0 END) /
        NULLIF(COUNT(e.email_id), 0),
        2
    ) AS bounce_rate_pct
FROM outreach_emails e
JOIN outreach_campaigns c ON e.campaign_id = c.campaign_id
GROUP BY c.campaign_id, c.campaign_name, c.target_region, e.sequence_step;

-- 2. Evaluate Follow-Up Contribution to Total Positive Replies
SELECT
    sequence_step,
    SUM(emails_sent) AS total_sent,
    SUM(positive_replies) AS positive_leads,
    ROUND(
        100.0 * SUM(positive_replies) / NULLIF(SUM(SUM(positive_replies)) OVER (), 0),
        2
    ) AS share_of_total_positive_replies_pct
FROM vw_outreach_sequence_metrics
GROUP BY sequence_step
ORDER BY sequence_step;

-- 3. Optimal Local Send Window Analysis
SELECT
    EXTRACT(HOUR FROM sent_local_time) AS local_send_hour,
    COUNT(email_id) AS total_sent,
    SUM(CASE WHEN replied = TRUE THEN 1 ELSE 0 END) AS replies,
    ROUND(100.0 * SUM(CASE WHEN replied = TRUE THEN 1 ELSE 0 END) / NULLIF(COUNT(email_id), 0), 2) AS reply_rate_pct
FROM outreach_emails
WHERE bounced = FALSE
GROUP BY 1
ORDER BY reply_rate_pct DESC;
