# SQL Data Analysis Case Study

A SQL project built to practice real business analysis using a
relational database I designed from scratch. The dataset is a
simulated retail company selling Technology, Furniture, and
Office Supplies across four regions of India.

Everything runs on SQLite — no server setup, no configuration,
just download and run.

---

## Why I Built This

I wanted a project that shows I can do more than just write
SELECT * FROM table. The goal was to answer actual business
questions the way a data analyst would in a real job — things
like "which products are losing money?", "who are our best customers?",
and "how are we trending quarter over quarter?".

I also wanted to understand the full workflow: schema design,
data modelling, writing JOINs across multiple tables, and
pulling out insights that are actually useful.

---

## Project Structure

```
sql-case-study/
│
├── 01_schema.sql            ← creates all 5 tables
├── 02_sample_data.sql       ← inserts ~30 customers, 65 orders, 130 line items
├── 03_analysis_queries.sql  ← 18 business queries with comments
├── run_queries.py           ← Python script to run everything and save output
│
├── outputs/
│   └── query_results.txt    ← all 18 query results (auto-generated)
│
└── README.md
```

---

## Database Schema

5 tables. Kept it simple but realistic enough for real analysis.

```
customers          categories
───────────        ──────────
customer_id   ──┐  category_id ◄──┐
customer_name   │  category_name  │
email           │  sub_category   │
city            │                 │
state           │  products        │
region          │  ──────────     │
segment         │  product_id     │
                │  product_name   │
orders          │  category_id ───┘
──────────      │  unit_price
order_id ──┐   │  cost_price
customer_id─┘──┘
order_date        order_items
ship_date         ───────────
ship_mode         item_id
order_status      order_id ───── orders
                  product_id ─── products
                  quantity
                  unit_price
                  discount
```

**Revenue formula:** `quantity × unit_price × (1 − discount)`
**Profit formula:** `revenue − (quantity × cost_price)`

---

## How to Run

**Option A — Python (easiest):**
```bash
python3 run_queries.py
```
This creates the database, inserts all data, runs all 18 queries,
and saves results to `outputs/query_results.txt`.

**Option B — DB Browser for SQLite (visual):**
1. Download DB Browser for SQLite (free at sqlitebrowser.org)
2. Open a new database → run `01_schema.sql` → run `02_sample_data.sql`
3. Paste any query from `03_analysis_queries.sql` into the Execute tab

**Option C — Command line:**
```bash
sqlite3 sales_case_study.db < 01_schema.sql
sqlite3 sales_case_study.db < 02_sample_data.sql
sqlite3 sales_case_study.db < 03_analysis_queries.sql
```

No pip installs needed. Python's built-in `sqlite3` module handles everything.

---

## Dataset Summary

| Table | Rows | Description |
|---|---|---|
| customers | 30 | Spread across North, South, East, West regions |
| categories | 15 | 3 main categories, 15 sub-categories |
| products | 25 | Mix of high-margin and low-margin products |
| orders | 65 | 2022–2023, includes 2 returns, 2 cancellations, 1 pending |
| order_items | 126 | ~2 line items per order on average |

---

## Queries Overview (18 total)

| # | Question | Type |
|---|---|---|
| Q1 | How many customers, orders, products? | Overview |
| Q2 | Order status breakdown (delivered / returned / cancelled) | Overview |
| Q3 | Customers by region and segment | Overview |
| Q4 | Full product list with margins | Overview |
| Q5 | Total revenue and profit | Revenue |
| Q6 | Revenue and profit by category | Revenue |
| Q7 | Revenue by region | Revenue |
| Q8 | Revenue by customer segment | Revenue |
| Q9 | Top 10 customers by lifetime revenue | Customer |
| Q10 | One-time buyers (never reordered) | Customer |
| Q11 | Repeat customers (3+ orders) | Customer |
| Q12 | Top 10 products by revenue | Product |
| Q13 | Profit margin by sub-category | Product |
| Q14 | Discount impact on profit | Product |
| Q15 | Monthly order and revenue trend | Time |
| Q16 | Quarterly revenue: 2022 vs 2023 | Time |
| Q17 | Ship mode usage and delivery time | Operations |
| Q18 | Customers at risk of churn | Advanced |

---

## Key Findings

These are the actual results from running the queries on the dataset.

### Overall Business Health (Q5)

| Metric | Value |
|---|---|
| Delivered Orders | 61 |
| Total Revenue | ₹16,48,722 |
| Total Profit | ₹3,40,972 |
| Overall Profit Margin | **20.7%** |

Solid overall margin. But the category breakdown tells a very
different story.

---

### Category Performance — Biggest Finding (Q6)

| Category | Revenue | Profit | Margin |
|---|---|---|---|
| Technology | ₹14,56,190 | ₹3,03,890 | **20.9%** |
| Furniture | ₹1,52,355 | ₹22,355 | **14.7%** |
| Office Supplies | ₹40,177 | ₹14,727 | **36.7%** |

Technology drives 88% of total revenue. Office Supplies has the
highest margin percentage but low absolute value. Furniture is
barely profitable.

**Sub-category detail (Q13) makes it worse:**

- Tables sub-category has a **-5.8% margin** (negative profit)
- Bookcases is at 1.8% — essentially break-even
- Both are getting heavily discounted (20%+ off regularly)
- Accessories (Mouse, Hub, Router) have 33%+ margins

---

### Discount Impact (Q14)

| Discount Level | Line Items | Total Profit |
|---|---|---|
| 0% (No discount) | 72 | ₹1,41,430 |
| 1–10% | 41 | ₹1,96,437 |
| 11–20% | 7 | ₹3,105 |

Once discounts cross 20%, profit collapses. This matches the
Furniture pattern — Tables and Bookcases are the most discounted
products and also have the lowest margins.

---

### Customer Insights (Q9, Q10, Q11)

**Top 3 customers by lifetime revenue:**

| Customer | Orders | Revenue |
|---|---|---|
| Suresh Rao (Bengaluru, Corporate) | 6 | ₹2,92,310 |
| Priya Sharma (Delhi, Corporate) | 5 | ₹2,72,720 |
| Rajesh Kumar (Mumbai, Consumer) | 6 | ₹2,04,110 |

Top 2 customers alone account for ~34% of total revenue.
That's a concentration risk worth flagging.

**One-time buyers:** 13 out of 30 customers (43%) never reordered.
These are prime targets for a retention campaign.

**Repeat customers (3+ orders):** 9 customers.
Suresh Rao and Rajesh Kumar both placed 6 orders across 2 years.

---

### Regional Performance (Q7)

| Region | Orders | Revenue | Avg Order Value |
|---|---|---|---|
| North | 20 | ₹6,12,415 | ₹30,621 |
| South | 19 | ₹5,48,770 | ₹28,883 |
| West | 17 | ₹3,85,952 | ₹22,703 |
| East | 5 | ₹1,01,585 | ₹20,317 |

East region has both the fewest orders and lowest average order
value. Worth investigating whether that's a market size issue
or a coverage gap.

---

### Quarterly Trend (Q16)

| | Q1 | Q2 | Q3 | Q4 |
|---|---|---|---|---|
| 2022 | ₹1,53,590 | ₹1,76,500 | ₹2,13,860 | ₹2,60,220 |
| 2023 | ₹1,35,555 | ₹1,87,482 | ₹2,84,860 | ₹2,36,655 |

2022 Q4 was the peak at ₹2.6L. 2023 Q3 beat it at ₹2.84L but
Q4 2023 dropped back significantly. Could be seasonal, could be
customer mix. Would need more data to say for sure.

---

### Churn Risk (Q18)

14 customers haven't ordered in 6+ months (as of Dec 2023).
Arun Mishra from Lucknow hasn't ordered in 530 days — longest gap
in the customer base. 3 of the 14 are Corporate segment customers
which makes it worth following up on.

---

## Assumptions and Limitations

- This is simulated data — patterns were designed intentionally
  so queries find meaningful results
- "Profit" here is gross profit only (revenue minus cost of goods).
  Doesn't account for shipping, overheads, etc.
- Returns and Cancellations are excluded from all revenue calculations
  (this is a deliberate assumption, not an oversight)
- Prices are in Indian Rupees (₹)
- "Churn" threshold was set at 180 days — this would vary by
  business in practice

---

## What I Would Add Next

If I extended this project:
- A stored procedure that generates a monthly summary report
- Customer RFM (Recency, Frequency, Monetary) scoring
- A Python script that connects SQLite output to a Matplotlib chart
- Indexes on `customer_id`, `order_date` columns for performance
- Testing with MySQL syntax (minor changes needed)

---

## Author

**Bhavesh Raut**
B.E. (AI & Data Science) | MBA — Business Analytics (SPPU)

[LinkedIn] | [GitHub]
