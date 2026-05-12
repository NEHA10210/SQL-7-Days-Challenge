# Day 1 — E-Commerce Sales Summary

## 🎯 What This Day Analyzes

This day focuses on **basic e-commerce business metrics** using fundamental SQL techniques:
- Total revenue, orders, and customer counts
- Monthly growth trends and seasonality
- Payment method distribution and installments
- Geographic distribution by state
- Order delivery status analysis

## 📊 Key Questions Answered

**Q1: How much revenue did Olist make?**
→ R$ 19,776,160.44 across 96,477 orders with average R$ 171.91 per order

**Q2: What's the growth trend over time?**
→ Steady growth Jan-Oct 2017, then **24x explosion in November 2017 (Black Friday!)**

**Q3: How do customers prefer to pay?**
→ **73.9% credit card** with average 3.5 monthly installments, 19% boleto, 7.1% debit

**Q4: Where are customers located?**
→ **SP (São Paulo) dominates with 42% of all orders**, followed by RJ and MG

**Q5: What's the delivery success rate?**
→ **97% successfully delivered**, only 0.6% cancelled = reliable operations

## 🔧 SQL Concepts Used

**Beginner Level:**
- `SELECT` — choose columns
- `FROM` — specify table
- `JOIN` — combine multiple tables
- `COUNT(DISTINCT)` — count unique values
- `SUM()` and `AVG()` — aggregate functions

**Intermediate Level:**
- `GROUP BY` — group data by column
- `ORDER BY` — sort results
- `LIMIT` — limit results
- `DATE_FORMAT()` — format dates
- Multiple table joins (2-3 tables)

## 📁 Files in This Folder

| File | Purpose |
|------|---------|
| `queries.sql` | All 5 SQL queries with comments |
| `results-summary.md` | Formatted results tables with findings |
| `README.md` | This file - day explanation |
| `screenshots/` | MySQL Workbench result images |

## 🎬 How to Use These Files

### Method 1: Learn & Execute
1. Open `queries.sql`
2. Copy **Query 1** to MySQL Workbench
3. Run it in your database
4. Compare YOUR results to `results-summary.md`
5. Read the insights below each table
6. Repeat for Queries 2-5

### Method 2: View Results
1. Open `results-summary.md`
2. See formatted tables with all metrics
3. Read "What this means" explanations
4. Check `screenshots/` for visual proof

## 🧠 Learning Outcome

After this day, you'll understand:
- ✅ Basic SELECT and aggregate functions
- ✅ How to JOIN multiple tables
- ✅ Using GROUP BY for segmentation
- ✅ Date formatting and trends
- ✅ Real-world business metrics

## 💡 Key Insight from This Day

> **Black Friday 2017 Effect:** November 2017 generated R$ 1,153,528 in revenue, 
> which is **24x the monthly baseline**. This single seasonal event demonstrates 
> why e-commerce companies must plan inventory and staffing around peak seasons.

## 🔍 Business Value

This day's analysis tells Olist:
- **Revenue base:** R$ 19.7M in 13 months = healthy growth trajectory
- **Customer acquisition:** Growing from 12 orders in Jan to 6,431 in Nov
- **Payment flexibility:** 73.9% credit card adoption shows customers accept installments
- **Geographic concentration:** SP dominance (42%) = focus on one market
- **Operational reliability:** 97% delivery success = strong logistics

## 📌 Quick Stats

| Metric | Value |
|--------|-------|
| Total Orders | 96,477 |
| Unique Customers | 96,477 |
| Unique Sellers | 2,970 |
| Total Revenue | R$ 19,776,160.44 |
| Avg Order Value | R$ 171.91 |
| Peak Month | November 2017 |
| Peak Month Revenue | R$ 1,153,528 |
| Growth Rate | 24x in 13 months |

## 🎓 SQL Skills by Query

- **Query 1:** COUNT, SUM, AVG, multiple tables
- **Query 2:** DATE_FORMAT, GROUP BY dates
- **Query 3:** ROUND, percentage calculations
- **Query 4:** GROUP BY with WHERE, ORDER BY
- **Query 5:** CASE WHEN for categorization

## 🚀 Next Steps

1. Complete all 5 queries in this day
2. Compare your results to `results-summary.md`
3. Take screenshots of each query output
4. Move to **Day 2 — Customer Segmentation**

→ **[Day 2 — Customer Segmentation](../Day-2-Customer-Segmentation/README.md)**

---

## 📞 Questions?

- Refer to `results-summary.md` for expected output
- Check `screenshots/` to see how your results should look
- Review `queries.sql` for SQL syntax details

**Difficulty Level:** ⭐⭐☆☆☆ (Beginner)  
**Time to Complete:** 30 minutes  
**Concepts Introduced:** 7
