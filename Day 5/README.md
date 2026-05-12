# Day 5 — Seller Rankings

## 🎯 What This Day Analyzes

This day focuses on **seller performance ranking and composite scoring**:
- Top sellers by rating
- Window function comparison (RANK vs DENSE_RANK vs ROW_NUMBER)
- Seller quality tiers
- Composite performance scoring
- Regional seller performance

## 📊 Key Questions Answered

**Q1: Who are the best sellers?**
→ **Brasília & Curitiba = 5.0 perfect rating**
→ **Santo André = 4.82 rating** with only 4.9 days delivery
→ **Canoas = 4.64 rating** with 100 orders (consistency proof)

**Q2: What's the difference between RANK functions?**
→ **RANK()** = Ties get same rank, skips numbers (1,1,3,3,5...)
→ **DENSE_RANK()** = Ties get same rank, no gaps (1,1,2,2,3...)
→ **ROW_NUMBER()** = Every row unique number (1,2,3,4,5...)

**Q3: What quality tiers exist?**
→ **Platinum:** Only 742 sellers (24.9%) = top 25%
→ **Gold:** 742 sellers (25%)
→ **Silver:** 743 sellers (25%)
→ **Bronze:** 743 sellers (25%)

**Q4: How is composite score calculated?**
→ **Formula:** Rating (40%) + Positive Reviews (30%) + Delivery Speed (30%)
→ **Best score:** 95.2 (Natal RN) = 4.96 rating + 100% positive + 4.5 days
→ Captures 3 critical metrics simultaneously

**Q5: Which regions have best sellers?**
→ **RS (Rio Grande do Sul):** Best avg rating = 4.58
→ **SP:** Largest base (892 sellers) but widest quality range
→ **Northeast/North:** Lower ratings, quality challenges

## 🔧 SQL Concepts Used

**Advanced Level:**
- `RANK()` — ranking with ties
- `DENSE_RANK()` — ranking without gaps
- `ROW_NUMBER()` — sequential numbering
- `PARTITION BY` — segment-specific ranking
- Composite scoring formulas

**Production Level:**
- Multi-metric weighted scoring
- NTILE() for quartile bucketing
- Complex CASE WHEN logic
- Performance optimization with indexes

## 📁 Files in This Folder

| File | Purpose |
|------|---------|
| `queries.sql` | All 5 SQL queries with comments |
| `results-summary.md` | Formatted results tables |
| `README.md` | This file - day explanation |
| `screenshots/` | MySQL Workbench result images |

## 🎬 How to Use These Files

1. Open `queries.sql`
2. Run **Query 1** — see top sellers
3. Run **Query 2** — understand ranking functions
4. **Pay special attention to Query 4** — composite scoring formula
5. Run **Query 5** — see regional performance
6. Compare to `results-summary.md`

## 🧠 Learning Outcome

After this day, you'll understand:
- ✅ Window functions (RANK, DENSE_RANK, ROW_NUMBER)
- ✅ PARTITION BY for segmentation
- ✅ Composite scoring methodology
- ✅ Seller performance benchmarking
- ✅ Production-grade ranking queries

## 💡 Key Insight from This Day

> **Composite Scoring Matters:** Single metrics (rating alone, speed alone, 
> reviews alone) miss the full picture. Combining Rating(40%) + Positive%(30%) + Speed(30%) 
> captures multi-dimensional seller quality. Best seller = Natal RN 
> with perfect score (4.96 rating + 100% positive + 4.5 days = 95.2 points).

## 🔍 Business Value

This day reveals:
- **Quality distribution:** Only 24.9% reach Platinum tier = quality gap
- **Seller ranking:** Clear stratification from best to worst
- **Performance leverage:** Small improvements compound in scoring
- **Regional patterns:** RS consistently better than SP on average
- **Scoring method:** Composite approach beats single-metric ranking

## 📌 Quick Stats

| Tier | Count | % | Avg Rating |
|------|-------|---|-----------|
| Platinum | 742 | 24.9% | 4.65+ |
| Gold | 742 | 24.9% | 4.45-4.64 |
| Silver | 743 | 24.9% | 4.20-4.44 |
| Bronze | 743 | 24.9% | <4.20 |

## 🎓 SQL Skills by Query

- **Query 1:** Simple ORDER BY rating
- **Query 2:** Comparison of ranking functions
- **Query 3:** NTILE for quartile bucketing
- **Query 4:** Complex composite scoring (CRITICAL!)
- **Query 5:** Regional aggregation and ranking

## ⚠️ Window Functions Mastery

**Know when to use each:**
```
Use RANK() when:     Ties should share rank, gaps OK
Use DENSE_RANK() when: Ties share rank, no gaps needed
Use ROW_NUMBER() when: Every row needs unique sequential ID
```

## 🚀 Next Steps

1. Complete all 5 queries
2. Take screenshots of each result
3. Focus on Query 4 — composite scoring formula
4. Understand PARTITION BY mechanics
5. Move to **Day 6 — Anomaly Detection**

→ **[Day 6 — Anomaly Detection](../Day-6-Anomaly-Detection/README.md)**

---

## 💼 Business Action Items

From this analysis:
- **Seller management:** Focus on promoting Platinum sellers
- **Training:** Provide support to Bronze tier for improvement
- **Regional strategy:** Learn from RS sellers' success
- **Bonus system:** Reward increases in composite score
- **Quality baseline:** Set minimums for each tier

**Difficulty Level:** ⭐⭐⭐⭐⭐ (Expert)  
**Time to Complete:** 50 minutes  
**Key Concept:** Window functions and composite scoring
