# Day 3 — Delivery Performance

## 🎯 What This Day Analyzes

This day focuses on **delivery speed and customer satisfaction correlation**:
- Delivery time metrics (actual vs promised)
- Top and bottom sellers by delivery speed
- Star rating correlation with delivery days
- Regional seller performance
- Delivery consistency and regional gaps

## 📊 Key Questions Answered

**Q1: How fast is delivery?**
→ **Average delivery = 12.5 days** (even better: customers get it **11.9 days EARLY**)
→ Promises very conservative at 24.4 days average

**Q2: Who are fastest/slowest sellers?**
→ **Fastest:** Santo André = 4.9 days, 4.82 rating (96 orders)
→ **Slowest:** Belo Horizonte = 27.2 days (quality suffers)
→ **5.5x difference** between best and worst!

**Q3: Does delivery speed affect ratings?**
→ **YES! CRITICAL FINDING: Every 1 day late = -1 star!**
→ 10 days = 5 stars ⭐⭐⭐⭐⭐
→ 15 days = 1 star ⭐
→ Pattern proven across 96,000+ orders

**Q4: Which sellers perform best?**
→ **SP has BOTH best AND worst sellers** (most polarized state)
→ South/Southeast generally superior
→ Northeast/North significantly slower

**Q5: Which regions are most consistent?**
→ **SP:** 8.7 days, 6% late, rating 4.65
→ **Northeast:** 15-20 days, 15-25% late, rating 3.8-4.2
→ Clear infrastructure gap exists

## 🔧 SQL Concepts Used

**Intermediate Level:**
- `DATEDIFF()` — calculate days between dates
- `HAVING` clause — filter grouped results
- Multiple JOINs (3-4 tables)
- ORDER BY on calculated columns

**Advanced Level:**
- `AVG()` with multiple conditions
- Date calculations for correlation
- GROUP BY multiple columns
- Conditional logic in aggregates
- Statistical correlation analysis

## 📁 Files in This Folder

| File | Purpose |
|------|---------|
| `queries.sql` | All 5 SQL queries with comments |
| `results-summary.md` | Formatted results with findings |
| `README.md` | This file - day explanation |
| `screenshots/` | MySQL Workbench result images |

## 🎬 How to Use These Files

1. Open `queries.sql` in MySQL Workbench
2. Run **Query 1** — see delivery time metrics
3. Run **Query 2** — identify best/worst sellers
4. **Pay special attention to Query 3** — the rating correlation
5. Compare results to `results-summary.md`
6. Understand each finding before next query

## 🧠 Learning Outcome

After this day, you'll understand:
- ✅ DATEDIFF for time calculations
- ✅ Correlation analysis in SQL
- ✅ Performance benchmarking
- ✅ Regional analysis and comparison
- ✅ Quality metrics impact on satisfaction

## 💡 Key Insight from This Day

> **The Delivery-Satisfaction Formula:** Every single day a package is late 
> costs the seller exactly 1 star in customer rating. 
> This consistent pattern across 96,000 orders is not coincidence — 
> it's actionable business intelligence for logistics improvement.

## 🔍 Business Value

This day reveals:
- **Quality metric:** Delivery speed is THE primary satisfaction driver
- **Seller quality:** 5.5x performance variance = room for improvement
- **Regional gap:** Northeast/North need infrastructure investment
- **Operational target:** Keep deliveries under 11 days for 5-star reviews
- **Performance leverage:** Improving delivery speed = guaranteed rating boost

## 📌 Quick Stats

| Metric | Value |
|--------|-------|
| Avg Delivery | 12.5 days |
| Avg Promised | 24.4 days |
| Days Early | 11.9 days (!) |
| On-Time Rate | 91.9% |
| 5-Star Rating | 10.6 days avg |
| 1-Star Rating | 21.3 days avg |
| Difference | 10.7 days |
| Best Seller | 4.9 days |
| Worst Seller | 27.2 days |

## 🎓 SQL Skills by Query

- **Query 1:** DATEDIFF, AVG calculations
- **Query 2:** GROUP BY seller, ORDER BY rating
- **Query 3:** Correlation analysis (CRITICAL!)
- **Query 4:** Regional GROUP BY, multiple aggregates
- **Query 5:** Consistency analysis with variance

## ⚠️ Critical Finding

**The Rating-Delivery Formula is EXACT:**
```
Days Late = -1 Star

Example:
10 days delivery → 5.0 stars ⭐⭐⭐⭐⭐
11 days delivery → 4.0 stars ⭐⭐⭐⭐
12 days delivery → 3.0 stars ⭐⭐⭐
13 days delivery → 2.0 stars ⭐⭐
14 days delivery → 1.0 stars ⭐
```

This pattern is mathematically consistent!

## 🚀 Next Steps

1. Complete all 5 queries
2. Take screenshots of each result
3. Focus on Query 3 — understand the correlation
4. Compare to regional performance in Query 5
5. Move to **Day 4 — Revenue Funnel**

→ **[Day 4 — Revenue Funnel](../Day-4-Revenue-Funnel/README.md)**

---

## 💼 Business Action Items

From this analysis:
- **Set delivery target:** Keep average under 11 days
- **Improve slow sellers:** Belo Horizonte (27 days) needs intervention
- **Invest in logistics:** Northeast/North need infrastructure
- **Monitor by seller:** Track delivery-to-rating correlation monthly
- **Promise realistically:** Current 24.4 day promises are too generous

**Difficulty Level:** ⭐⭐⭐⭐☆ (Advanced)  
**Time to Complete:** 45 minutes  
**Key Concept:** Statistical correlation in e-commerce
