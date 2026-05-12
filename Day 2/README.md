# Day 2 — Customer Segmentation

## 🎯 What This Day Analyzes

This day focuses on **understanding customer behavior and value** using segmentation:
- Top spender analysis and purchase patterns
- Customer value segments (High/Mid/Low)
- Customer lifetime value calculations
- Customer loyalty classification (One-time vs Repeat vs Loyal)
- Customer behavior patterns and lifetime value

## 📊 Key Questions Answered

**Q1: Who are the top spenders?**
→ Top customer spent **R$ 13,664.08 but in only 1 order!** (impulse buy)
→ Most loyal customer made 4 orders totaling R$ 4,655

**Q2: What does High-Value mean?**
→ High spending ≠ High loyalty. Top spender has 1 order, most loyal has 4 orders
→ Spending and loyalty are different metrics

**Q3: How many High-Value customers exist?**
→ Only **87 customers (0.1%)** are high-value
→ **21,097 customers (22%)** are mid-value = revenue drivers
→ **72,173 customers (75.1%)** are low-value

**Q4: How loyal are customers?**
→ **94.2% are one-time buyers** (90,556 customers)
→ Only **0.2% are truly loyal** (228 customers with 4+ orders)
→ Loyal customers spend **3x more** (R$ 506 vs R$ 160)

**Q5: What patterns emerge?**
→ Top spenders = impulse purchases, not loyalty
→ True loyalty = consistent repeat orders
→ Focus should be on retention, not just acquisition

## 🔧 SQL Concepts Used

**Intermediate Level:**
- `CASE WHEN` — conditional logic for segments
- Nested subqueries — customers with calculated metrics
- `COUNT()` with conditions — conditional counting
- Window functions (introduced)
- Percentage calculations

**Advanced Level:**
- Multi-level CTEs — Customer stats preparation
- AVG/SUM with CASE — conditional aggregates
- Ordering by calculated fields
- Complex WHERE conditions with AND/OR

## 📁 Files in This Folder

| File | Purpose |
|------|---------|
| `queries.sql` | All 5 SQL queries with comments |
| `results-summary.md` | Formatted results tables with findings |
| `README.md` | This file - day explanation |
| `screenshots/` | MySQL Workbench result images |

## 🎬 How to Use These Files

1. Open `queries.sql` in MySQL Workbench
2. Run **Query 1** — see top spenders
3. Run **Query 2** — see value segmentation
4. Compare to `results-summary.md`
5. Understand the insights before moving to next query
6. Repeat for Queries 3-5

## 🧠 Learning Outcome

After this day, you'll understand:
- ✅ Customer segmentation strategies
- ✅ Lifetime value calculations
- ✅ CASE WHEN for categorization
- ✅ Loyalty vs spending patterns
- ✅ Business value of retention

## 💡 Key Insight from This Day

> **The Retention Crisis:** 94.2% of customers are one-time buyers. 
> Only 228 loyal customers (0.2%) exist, but they spend 3x more. 
> Converting just 1% of one-time to repeat buyers = massive revenue increase.

## 🔍 Business Value

This day reveals:
- **Acquisition problem:** Nearly all customers buy once and leave
- **Retention opportunity:** Converting one-time to repeat = 3x revenue potential
- **High-value reality:** Top spenders often single impulse purchases
- **True loyalty:** Rare but extremely valuable (0.2% of base)
- **Revenue driver:** Mid-value customers drive 43.5% of revenue despite being 22%

## 📌 Quick Stats

| Segment | Count | % | Avg Spend | Revenue |
|---------|-------|---|-----------|---------|
| High Value | 87 | 0.1% | R$ 894 | R$ 77,799 |
| Mid Value | 21,097 | 22% | R$ 408 | R$ 8.6M |
| Low Value | 72,173 | 75.1% | R$ 93 | R$ 6.7M |
| Loyal (4+) | 228 | 0.2% | R$ 507 | R$ 115K |
| One-time | 90,556 | 94.2% | R$ 161 | R$ 14.6M |

## 🎓 SQL Skills by Query

- **Query 1:** Top N analysis, ORDER BY DESC
- **Query 2:** CASE WHEN segmentation
- **Query 3:** Detailed breakdown with percentages
- **Query 4:** Loyalty classification with COUNT
- **Query 5:** Pattern analysis and insights

## ⚠️ Key Realization

**Spending ≠ Loyalty:** Don't confuse revenue with retention. 
Top spender (R$ 13,664) bought once. 
Loyal customer bought 4 times at R$ 4,655 total. 
One-time spike ≠ sustainable revenue.

## 🚀 Next Steps

1. Complete all 5 queries in this day
2. Take screenshots of each query output
3. Compare results to `results-summary.md`
4. Understand the customer segmentation
5. Move to **Day 3 — Delivery Performance**

→ **[Day 3 — Delivery Performance](../Day-3-Delivery-Performance/README.md)**

---

## 💼 Business Action Items

From this analysis:
- Focus on **retention programs** for one-time buyers
- Develop **loyalty rewards** targeting mid-value segment
- Create **repeat purchase incentives** to shift customers
- Monitor **churn rate** monthly
- Calculate **lifetime value** for each segment

**Difficulty Level:** ⭐⭐⭐☆☆ (Intermediate)  
**Time to Complete:** 40 minutes  
**Concepts Introduced:** 5 new SQL techniques
