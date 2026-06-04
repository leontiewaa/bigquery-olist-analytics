# BigQuery E‑Commerce Analytics (Olist)

**Project:** Customer analytics using Google BigQuery — RFM segmentation and customer acquisition trends.

**Dataset:** Brazilian E‑Commerce (Olist) — 100k+ orders, 95k+ customers

**Skills demonstrated:**
- Loading CSV data into BigQuery
- Writing CTEs (`WITH` clauses) and window functions (`NTILE`)
- Customer segmentation with `CASE WHEN`
- Time-series analysis (new customers by month)
- Cloud SQL for large-scale analytics

---

## 📊 Key Results

### RFM Segment Distribution

| Segment | Customers | % |
|---------|-----------|-----|
| Hibernating | 24,223 | 25.2% |
| Lost | 23,824 | 24.8% |
| Loyal | 14,971 | 15.6% |
| Champions | 11,900 | 12.4% |
| Regular | 11,775 | 12.3% |
| New | 9,402 | 9.8% |

### Customer Acquisition (New Customers by Month)

- **Peak month:** November 2017 — 7,304 new customers
- **Growth started:** January 2017
- **Stabilized level:** 6,000–7,000 monthly (Jan–Aug 2018)

[Full table in results/new_customers_by_month.csv]

---

## 🛠️ SQL Queries

| Query | Description |
|-------|-------------|
| `01_rfm_detailed.sql` | RFM metrics (Recency, Frequency, Monetary) per customer |
| `02_rfm_segment_distribution.sql` | Customer counts by segment |
| `03_new_customers_by_month.sql` | Monthly new customer acquisition |

---

## 🔗 How to reproduce

1. Create Google Cloud account (free tier — BigQuery Sandbox)
2. Upload Olist CSV files to BigQuery
3. Run queries from `/sql` folder

---

## 📅 Status

✅ Completed — June 2026  
📌 Part of data analyst portfolio (cloud SQL)