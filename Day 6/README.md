# Day 6 — Anomaly Detection

## 🎯 What This Day Analyzes

This day focuses on **finding unusual patterns using statistical analysis**:
- Extreme late deliveries (outliers)
- Seller quality drops (fraud indicators)
- Revenue spikes (seasonal patterns)
- Regional delivery anomalies
- Product category quality issues

## 📊 Key Questions Answered

**Q1: What's the most extreme late delivery?**
→ **147 days late!** (5 months late!)
→ Promised Aug 3, 2017 → Delivered Mar 9, 2018
→ Some customers still gave 5 stars (very patient!)
→ Most gave 3-4 stars (understandably upset)

**Q2: Do sellers suddenly drop in quality?**
→ **Rio de Janeiro = -1.33 rating drop** in one month!
→ **86% of orders** got poor reviews that month
→ **Likely scenario:** Switched to counterfeit goods
→ Pattern: Good seller → switches to fraud → caught quickly

**Q3: When do revenue spikes happen?**
→ **2017-11-24 (Black Friday) = Z-score 10.46!**
→ **Normal daily revenue:** R$ 25,241
→ **That day's revenue:** R$ 175,251 = **6.9x normal!**
→ Revenue spikes are PREDICTABLE (seasonal)

**Q4: Do all states have late delivery problems?**
→ **SHOCKING:** **EVERY state has >75% late rate!**
→ **RO (Rondônia) = 97.1% late** (almost all orders!)
→ **Even SP = 94.1% late** (best performing state!)
→ **System-wide failure,** not just regional issue

**Q5: Which product categories have quality issues?**
→ **Fashion Male Clothing = 22.6% poor reviews**
→ **Office Furniture = 21.9% poor reviews**
→ **Audio = 21.6% poor reviews**
→ Likely supplier quality problems

## 🔧 SQL Concepts Used

**Advanced Level:**
- `STDDEV()` — standard deviation for baselines
- **Z-Score calculation:** (value - avg) / stddev
- `LAG()` — period-over-period comparison
- `DATEDIFF()` — extreme value identification
- `ABS()` — absolute value calculations

**Production Level:**
- Statistical anomaly detection
- Threshold-based alerting
- Multi-level outlier identification
- Alert classification (CRITICAL, WARNING, MONITOR)

## 📁 Files in This Folder

| File | Purpose |
|------|---------|
| `queries.sql` | All 5 SQL queries with comments |
| `results-summary.md` | Formatted results tables |
| `README.md` | This file - day explanation |
| `screenshots/` | MySQL Workbench result images |

## 🎬 How to Use These Files

1. Open `queries.sql`
2. Run **Query 1** — extreme late deliveries
3. Run **Query 2** — seller quality drops
4. **Pay special attention to Query 3** — Z-score calculation
5. Run **Query 4** — regional analysis (shocking findings!)
6. Run **Query 5** — category quality issues
7. Compare to `results-summary.md`

## 🧠 Learning Outcome

After this day, you'll understand:
- ✅ Statistical anomaly detection
- ✅ Z-Score calculation and interpretation
- ✅ Standard deviation for baselines
- ✅ LAG for trend detection
- ✅ Alert classification systems

## 💡 Key Insight from This Day

> **The Delivery Promise Crisis:** Every single Brazilian state has >75% late 
> delivery rate, with best-performing SP at 94.1% late. This is NOT a logistics 
> problem — this is a PROMISE problem. Either promises are unrealistically 
> conservative, or the entire logistics system is broken. This is THE biggest 
> customer satisfaction issue.

## 🔍 Business Value

This day reveals:
- **System failure:** 94%+ late is not acceptable for any state
- **Fraud indicators:** Rating drops (-1.33) = counterfeit goods likely
- **Seasonal patterns:** Black Friday spikes predictable (6.9x normal)
- **Quality issues:** Fashion/Office categories need supplier review
- **Urgent action:** Promise dates need immediate reset

## 📌 Quick Stats

| Metric | Value |
|--------|-------|
| Max Late Days | 147 days (5 months!) |
| Worst Seller Drop | -1.33 rating |
| Black Friday Spike | 10.46 Z-score |
| Revenue Spike | 6.9x normal |
| Worst State Late % | 97.1% (RO) |
| Best State Late % | 94.1% (SP) |
| Fashion Poor % | 22.6% |
| Office Poor % | 21.9% |

## 🎓 SQL Skills by Query

- **Query 1:** DATEDIFF for extreme values
- **Query 2:** LAG for quality tracking
- **Query 3:** Z-Score calculation (CRITICAL!)
- **Query 4:** System-wide analysis with thresholds
- **Query 5:** Category-level anomaly detection

## ⚠️ Z-Score Interpretation

```
Z-Score < 1.0  = Normal variation
Z-Score 1-2    = Slightly unusual
Z-Score 2-3    = Unusual (investigate)
Z-Score 3+     = Extreme anomaly (act!)
Z-Score 10+    = Extreme (1 in 10M event)
```

**Black Friday Z-score 10.46 = ultra-rare event!**

## 🚀 Next Steps

1. Complete all 5 queries
2. Take screenshots of each result
3. Focus on Query 3 and 4 — shocking findings!
4. Understand Z-Score calculation thoroughly
5. Move to **Day 7 — Fraud Detection**

→ **[Day 7 — Fraud Detection](../Day-7-Fraud-Detection/README.md)**

---

## 💼 Business Action Items

From this analysis:
- **URGENT:** Reset all promised delivery dates
- **Logistics audit:** Investigate 94% late rate root cause
- **Supplier review:** Fashion/Office categories need overhaul
- **Quality monitoring:** Implement monthly rating drop alerts
- **Seasonal planning:** Prepare for Black Friday 6.9x spikes

**Difficulty Level:** ⭐⭐⭐⭐⭐ (Expert)  
**Time to Complete:** 55 minutes  
**Key Concept:** Statistical anomaly detection in e-commerce

🚨 **Critical Finding:** The 94%+ late delivery rate is the biggest operational issue!
