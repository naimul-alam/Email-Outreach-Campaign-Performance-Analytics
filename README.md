# Email Outreach & Campaign Performance Analytics

## Project Overview
An operational analytics dashboard designed to monitor cold email outreach campaigns, multi-step follow-up performance, send-time optimization, and domain deliverability metrics.

- **Live Portfolio & Dashboard Visuals:** [View on Notion](https://naimul-alam.notion.site/Naimul-Alam-Data-Analytics-Portfolio-41cd70580cf380b49802ffe30b506e74)

## Tools & Skills Applied
- **PostgreSQL:** Campaign log aggregation, follow-up sequence attribution, and send-window performance views.
- **Excel:** Raw campaign CSV cleanup, bounce classification, and time-zone alignment.
- **Power BI:** Multi-touch attribution visuals, sequence drop-off analysis, and daily pacing trackers.

## Key DAX Measures Used
- `Delivered Emails = CALCULATE(COUNTROWS(Fact_Emails), Fact_Emails[Bounced] = 0)`
- `Positive Reply Rate % = DIVIDE(CALCULATE(COUNTROWS(Fact_Emails), Fact_Emails[Reply_Sentiment] = "Positive"), [Delivered Emails], 0)`
- `Bounce Rate % = DIVIDE(CALCULATE(COUNTROWS(Fact_Emails), Fact_Emails[Bounced] = 1), COUNTROWS(Fact_Emails), 0)`

## Key Business Insights
- **Follow-Up Impact:** Over 45% of total positive replies came from **Follow-Up #1** and **Follow-Up #2** rather than the initial touchpoint.
- **Send-Window Timing:** Emails scheduled during the recipient's local morning window (9:00 AM – 11:30 AM) generated significantly higher engagement than afternoon sends.
