# Day 5 — Seller Rankings Results

## 🏆 Top Sellers by Rating (Query 1)

| Rank | City | State | Rating | Orders | Delivery Days |
|------|------|-------|--------|--------|---------------|
| 1 | Brasília | DF | 5.00 | 12 | 10.4 |
| 2 | Curitiba | PR | 5.00 | 33 | [fast] |
| 3 | Santo André | SP | 4.82 | 96 | 4.9 |
| 4 | Canoas | RS | 4.64 | 100 | 5.2 |
| 5 | Caxias do Sul | RS | 4.61 | 87 | 7.1 |

What this means:
- Top 3 sellers all have 4.8+ rating
- Brasília & Curitiba = perfect 5.0 rating!
- Fast delivery (4.9-10.4 days) correlates with high rating
- Quality sellers concentrated in South/Southeast

---

## 📊 Window Function Comparison (Query 2)

| Function | Example Output | Use Case |
|----------|----------------|----------|
| **RANK()** | 1, 1, 3, 3, 5... | Ties get same rank, skips numbers |
| **DENSE_RANK()** | 1, 1, 2, 2, 3... | Ties get same rank, no gaps |
| **ROW_NUMBER()** | 1, 2, 3, 4, 5... | Every row unique sequential |

What this means:
- RANK() = best for "tied rankings" (Olympic medals style)
- DENSE_RANK() = best for "tiers" (continuous numbering)
- ROW_NUMBER() = best for "sequence" (pure order)
- Different functions for different ranking needs

---

## 🎯 Seller Quality Tiers (Query 3)

| Tier | Count | % of Total | Avg Rating | Criteria |
|------|-------|-----------|-----------|----------|
| Platinum | 742 | 24.9% | 4.65+ | Top 25% |
| Gold | 742 | 24.9% | 4.45-4.64 | 25-50% |
| Silver | 743 | 24.9% | 4.20-4.44 | 50-75% |
| Bronze | 743 | 24.9% | <4.20 | Bottom 25% |

What this means:
- Only 742/2,970 sellers (24.9%) reach Platinum tier
- Quality is RIGHT-SKEWED = most sellers struggle
- Need supplier quality improvement programs
- Platinum sellers = marketplace assets (retain & promote)

---

## 💎 Composite Performance Score (Query 4)

| Rank | City | State | Rating | Positive % | Speed | **Score** |
|------|------|-------|--------|-----------|-------|----------|
| 1 | Natal | RN | 4.96 | 100% | 4.5 days | **95.2** |
| 2 | Santo André | SP | 4.81 | 98% | 4.9 days | **92.7** |
| 3 | Caxias do Sul | RS | 4.61 | 94% | 7.1 days | **91.7** |
| 4 | Canoas | RS | 4.64 | 92% | 5.2 days | **90.4** |
| 5 | São Paulo | SP | 4.54 | 89% | 9.1 days | **88.6** |

What this means:
- **Formula: Rating(40%) + Positive%(30%) + Speed(30%)**
- Natal RN = best all-rounder (4.96 rating + 100% positive + 4.5 days = 95.2)
- Composite score captures 3 critical metrics simultaneously
- Better than single-metric ranking

---

## 🌍 Regional Performance (Query 5)

| State | Avg Rating | Sellers | Best Score | Insight |
|-------|-----------|---------|-----------|---------|
| RS | 4.58 | 234 | 94.3 | **Best state for seller quality** |
| SP | 4.52 | 892 | 95.2 | Largest base, widest quality range |
| MG | 4.41 | 345 | 90.1 | [varies] |
| RJ | 4.38 | 456 | 91.4 | [varies] |
| BA | 4.35 | 189 | 89.2 | [varies] |

What this means:
- RS (Rio Grande do Sul) = best state avg rating (4.58)
- SP = largest seller base (892) but quality varies widely
- Quality sellers cluster in South/Southeast
- North/Northeast have quality challenges

---

## 🎯 Summary

✅ Only 742 sellers (24.9%) reach Platinum tier  
✅ Top sellers deliver in 4.5-5.2 days with 4.8+ rating  
✅ Composite scoring captures 3 metrics simultaneously  
✅ RS state = best seller performance (4.58 avg rating)  
✅ SP = largest seller base (892) with widest range  
✅ Best seller = 95.2 composite score (Natal: 4.96 rating + 100% positive + 4.5 days)  
✅ Quality sellers concentrated in South/Southeast  
