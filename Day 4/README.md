# Day 4 — Revenue Funnel & Trends

## 🎯 What This Day Analyzes

This day focuses on **revenue growth, seasonal patterns, and product categories**:
- Order funnel completion rates
- Quarterly revenue growth and trends
- Top product categories by revenue
- Best performing quarters
- Category consistency over time

## 📊 Key Questions Answered

**Q1: What's the order funnel completion?**
→ **97.02% delivered** (excellent!)
→ Only **0.63% cancelled** (very low!)
→ Return rate = 0.19% (outstanding)

**Q2: How fast is revenue growing?**
→ Q4 2017 = **1,645% growth** (Black Friday explosion!)
→ Baseline growth Q1-Q3 = 50-100% per quarter
→ Then **peak in Q4 2017**, then decline in 2018

**Q3: What categories drive revenue?**
→ **Health & Beauty = 9.26%** (most consistent)
→ **Watches & Gifts = 8.87%** (highest price point R$ 164)
→ **Bed, Bath & Table = 7.63%**
→ Top 5 = 38% of all orders

**Q4: Which quarter is best?**
→ **Q4 2017 is the clear winner** for revenue
→ Likely represents 40%+ of annual revenue
→ Black Friday/Cyber Monday effect

**Q5: Which categories are most stable?**
→ **Health & Beauty** = appears in top 3 every quarter
→ **Watches & Gifts** = strong in Q2, Q3, Q4
→ **Electronics** = highly seasonal (inconsistent)

## 🔧 SQL Concepts Used

**Intermediate Level:**
- `DATE_FORMAT()` — extract quarters
- `SUM()` with GROUP BY
- Window functions introduction
- CTE (WITH clause) basics

**Advanced Level:**
- CTEs for multi-step calculations
- `LAG()` function — period-over-period comparison
- Percentage calculations with LAG
- CASE WHEN for categorization
- Complex GROUP BY patterns

## 📁 Files in This Folder

| File | Purpose |
|------|---------|
| `queries.sql` | All 5 SQL queries with comments |
| `results-summary.md` | Formatted results tables |
| `README.md` | This file - day explanation |
| `screenshots/` | MySQL Workbench result images |

## 🎬 How to Use These Files

1. Open `queries.sql`
2. Run **Query 1** — see funnel completion
3. Run **Query 2** — see quarterly trends
4. Run **Query 3** — see category performance
5. Run **Query 4** — identify best quarters
6. Run **Query 5** — track category consistency
7. Compare to `results-summary.md` for insights

## 🧠 Learning Outcome

After this day, you'll understand:
- ✅ Funnel analysis and conversion rates
- ✅ Quarterly/seasonal trend analysis
- ✅ Product category performance
- ✅ Growth metrics and calculations
- ✅ CTEs and window functions basics

## 💡 Key Insight from This Day

> **The Seasonal Revenue Pattern:** Q4 2017 generated 10-15x more revenue 
> than baseline quarters. This single season (likely Nov-Dec) likely represents 
> 40%+ of annual revenue. E-commerce companies MUST plan inventory, 
> staffing, and logistics around this concentrated revenue period.

## 🔍 Business Value

This day reveals:
- **Funnel health:** 97% delivery completion = strong operations
- **Growth pattern:** Steady 50-100% QoQ growth until Black Friday spike
- **Revenue concentration:** Q4 dominates = risky dependency
- **Category strength:** Health & Beauty consistency = reliable category
- **Seasonal planning:** Must prepare 6+ months in advance for Q4

## 📌 Quick Stats

| Metric | Value |
|--------|-------|
| Delivered Orders | 96,478 (97.02%) |
| Cancelled Orders | 625 (0.63%) |
| Return Rate | 0.19% |
| Q4 2017 Revenue | [Highest] |
| Q4 Growth Rate | 1,645% |
| Top Category | Health & Beauty |
| Top Category % | 9.26% |
| 2nd Category | Watches & Gifts |
| 2nd Category Price | R$ 164 avg |

## 🎓 SQL Skills by Query

- **Query 1:** Simple aggregates with status field
- **Query 2:** CTE, LAG, percentage growth
- **Query 3:** Category aggregation, ranking
- **Query 4:** Identifying peak performance
- **Query 5:** Consistency tracking over time

## ⚠️ Critical Risk

**Revenue Concentration:** If 40%+ of annual revenue comes from Q4, 
the company is:
- Vulnerable to Q4 disruptions
- Over-dependent on single season
- Under-generating Q1-Q3 revenue
- Needs diversification strategy

## 🚀 Next Steps

1. Complete all 5 queries
2. Take screenshots of each result
3. Pay attention to Q4 2017 dominance
4. Understand category performance
5. Move to **Day 5 — Seller Rankings**

→ **[Day 5 — Seller Rankings](../Day-5-Seller-Rankings/README.md)**

---

## 💼 Business Action Items

From this analysis:
- **Inventory planning:** Build 2x normal stock for Q4
- **Staffing:** Hire seasonal workers for Oct-Dec
- **Marketing:** Start Q4 campaigns in September
- **Category focus:** Promote Health & Beauty year-round
- **Growth strategy:** Develop Q1-Q3 revenue drivers

**Difficulty Level:** ⭐⭐⭐⭐☆ (Advanced)  
**Time to Complete:** 50 minutes  
**Key Concept:** Seasonal trend analysis and CTEs
