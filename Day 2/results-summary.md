# Day 2 — Customer Segmentation Results

## 👥 Top Spenders (Query 1)

| Rank | Amount (R$) | Orders | Insight |
|------|------------|--------|---------|
| #1 | 13,664.08 | 1 | Top spender = only 1 order! |
| #2 | 7,571.63 | 2 | Second highest = 2 orders |
| Most Orders | 4,655 | 4 | c8460e... = most loyal customer |

What this means:
- Top spender (R$ 13,664) bought only ONCE but spent huge amount
- Spending ≠ Loyalty (don't confuse revenue with customer loyalty)
- Loyal customers place multiple orders at moderate spend

---

## 💰 Customer Value Segments (Query 2)

| Segment | Count | % of Total | Avg Spend (R$) | Total Revenue (R$) |
|---------|-------|-----------|----------------|--------------------|
| High Value | 87 | 0.1% | 894.25 | 77,799 |
| Mid Value | 21,097 | 22% | 407.95 | 8,606,574 |
| Low Value | 72,173 | 75.1% | 93.36 | 6,738,087 |

What this means:
- Only 0.1% are high-value customers (very rare!)
- 75.1% are low-value customers (majority)
- Mid-value drives MOST revenue despite being only 22% of customers

---

## 📊 Detailed Segmentation (Query 3)

| Segment | Customers | % | Avg Spend | Total Revenue | Revenue % |
|---------|-----------|---|-----------|----------------|-----------|
| High Value | 87 | 0.1% | R$ 894.25 | R$ 77,799 | 0.39% |
| Mid Value | 21,097 | 22% | R$ 407.95 | R$ 8,606,574 | 43.5% |
| Low Value | 72,173 | 75.1% | R$ 93.36 | R$ 6,738,087 | 34.05% |

What this means:
- Mid-value customers are the REVENUE ENGINE
- Despite being only 22% of customer base, they drive 43.5% of revenue
- High-value customers don't contribute much to total (only 0.39% of revenue)

---

## 🎯 Customer Loyalty Classification (Query 4)

| Buyer Type | Count | % of Total | Avg Spend (R$) | Total Revenue (R$) |
|-----------|-------|-----------|----------------|--------------------|
| One-time Buyers | 90,556 | 94.2% | 160.76 | 14,565,432 |
| Returning (2-3x) | 2,573 | 2.7% | 291.03 | 748,568 |
| Loyal (4+ orders) | 228 | 0.2% | 506.79 | 115,548 |

What this means:
- **94.2% NEVER buy again!** (one-time customers only)
- Only 228 truly loyal customers (0.2% of customer base)
- **Loyal customers spend 3x more** (R$ 506 vs R$ 160)
- This is the BIGGEST retention problem

---

## 💎 High-Value Customer Patterns (Query 5)

| Type | Count | Avg Orders | Avg Spend | Key Pattern |
|------|-------|-----------|-----------|------------|
| Top Spenders | [varies] | 1-2 | Very High | Often impulse buys |
| Loyal High-Value | 228 | 4+ | R$ 506 | Repeat purchases |

What this means:
- High spending ≠ High loyalty
- Top spenders may be single impulse purchases
- True loyalty = consistent repeat orders
- Focus on converting one-time to repeat buyers

---

## 🎯 Summary

✅ Top spender = R$ 13,664 but only 1 order  
✅ 75.1% are low-value customers (R$ 93 avg spend)  
✅ Mid-value customers drive 43.5% of revenue (despite being only 22%)  
✅ **94.2% are one-time buyers** (RETENTION CRISIS!)  
✅ Only 228 loyal customers (0.2% of base)  
✅ Loyalty = 3x higher customer value  
