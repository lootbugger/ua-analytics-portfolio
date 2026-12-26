# Action Memo: Meta Ads Performance Audit & Budget Reallocation Plan

- **To:** Head of UA / UA Lead
- **From:** Junior User Acquisition Manager
- **Dataset:** Public Kaggle Meta Ads export (`KAG_conversion_data.csv`, 1,143 ads, 3 campaigns)
- **Full Audit Workbook:** [Case 3 - Meta Ads Performance Audit (Google Sheets)](https://docs.google.com/spreadsheets/d/1orvuf8aPPuzurk4S45bTyu3hm8apccBxNBx6PxGAieM/edit?usp=drivesdk)
- **Profitability Assumption:** Net LTV / AOV = **$60 per Approved Conversion** (`Break-Even CPA = $60.00`; `Target Operating CPA <= $50.00`, i.e. `>= 120% ROAS`)

---

## 1. Executive Summary

At the account level, Meta Ads looks marginally profitable: **$58,705.23** spent, **1,079 purchases**, **$54.41 blended CPA**, **110.3% Est. ROAS**, and **+$6,034.77 net profit**.

However, headline numbers hide a severe structural leak:
- **Campaign `1178`** consumes **94.8% of total spend ($55,662.15)** and is **unprofitable** (`$63.83 CPA`, `94.0% ROAS`, **-$3,342.15 net loss**).
- **Campaign `936`** (`4.9%` of spend, `$2,893.37`) generates **+$8,086.63 profit** (`$15.81 CPA`, `379.5% ROAS`) and single-handedly keeps the entire account green.
- The root cause of the bleed is a classic **CTR/CPC optimization trap**: older demographics (`F 45-49`, `F 40-44`, `M 45-49`) deliver the highest CTR and cheapest CPC, so the algorithm poured **47.9% of total budget ($28,147.25)** into them - yet their blended CPA is **$93.51** (**-$10,087.25 net loss**).

**Bottom line:** Cutting losing demographics and top-5 bleeding interests, cleaning `45-49` out of mid-tier interests, and enforcing automated Stop-Loss rules immediately improves blended CPA from **$54.41 -> ~$39.30** (`Est. ROAS 110% -> ~153%`) before scaling winners.

---

## 2. Cut / Pause (Stop the Bleed Immediately)

1. **Pause 3 unprofitable demographic segments (`F 45-49`, `F 40-44`, `M 45-49`):**
   - `F 45-49`: **$13,433.21** spend (`22.9%` of total), **highest CTR (`0.0246%`) and cheapest CPC (`$1.42`)**, yet **$119.94 CPA** (`50.0% ROAS`).
   - `F 40-44`: **$7,396.58** spend, **$79.53 CPA**.
   - `M 45-49`: **$7,317.46** spend, **$76.22 CPA**.
   - **Combined impact:** Frees **$28,147.25** (`47.9%` of budget) and eliminates **-$10,087.25** in net losses.
2. **Pause Top 5 budget-burning Interests (`27`, `28`, `25`, `18`, `63`):**
   - Together they spend **$14,895.01** (`25.4%` of budget) at **$81.84 blended CPA** (`73.3% ROAS`, **-$3,975.01 net loss**).
   - Worst offender: **Interest `27`** (`$5,176.17` spend, `$95.85 CPA`, `-$1,936.17` loss).
3. **Implement automated Stop-Loss rules (pause zero-purchase burners):**
   - **38 individual ads** spent **$100+ with 0 purchases**, burning **$6,990.63** (`11.9%` of total spend).
   - **Rule to add:** Auto-pause any ad reaching `1.5x-2.0x Target CPA` (`$75-$100`) with `0` approved conversions.

---

## 3. Optimize / Fix (Do Not Kill High-Volume Gray Zones)

1. **Clean `45-49` out of high-volume break-even Interests (`16` and `10`) instead of pausing them:**
   - **Interest `16`** (`$8,084.91` spend, `$57.34 CPA`, `104.6% ROAS`): excluding `45-49` drops CPA to **$39.47** (`152.0% ROAS`) and lifts net profit from **+$375 -> +$2,382**.
   - **Interest `10`** (`$5,086.38` spend, `$55.89 CPA`, `107.3% ROAS`): excluding `45-49` drops CPA to **$41.96** (`143.0% ROAS`) and lifts net profit from **+$374 -> +$1,281**.
2. **Fix optimization objective & consolidate fragmented structure (Modern Meta Ads Best Practice):**
   - This account is fragmented across **1,143 micro-ads** and **40 interest buckets**, and behaves like a CPC/link-click-optimized setup (flooding cheap-click `F 45-49`).
   - **Next-sprint structural upgrade:** Consolidate winning audiences into a **Broad (`30-39`, `M 40-44`) Purchase/CAPI-optimized CBO campaign** so Meta exits Learning Phase (~50 purchases/week per ad set) and optimizes directly for paying users instead of cheap clicks.

---

## 4. Scale (Reallocate Freed Budget)

Reallocate freed spend gradually (**+15-20% every 2-3 days** to avoid Learning Phase resets) into proven sub-$50 CPA segments:

- **Core Winning Demographics:**
  - **`M 30-34`**: `$7,640.92` spend, **299 purchases**, **$25.55 CPA** (`234.8% ROAS`) - lowest CTR (`0.0120%`), highest purchase efficiency.
  - **`F 30-34`**: `$7,611.48` spend, **195 purchases**, **$39.03 CPA** (`153.7% ROAS`).
  - **`M 35-39`**: `$5,051.08` spend, **112 purchases**, **$45.10 CPA** (`133.0% ROAS`).
- **Top 5 Winning Interests (with volume `>= $500` spend):**
  - **`29`** (`$5,045` spend, `$38.22 CPA`, `+$2,875` profit), **`15`** (`$2,597`, `$41.23 CPA`), **`20`** (`$1,961`, `$41.72 CPA`), **`21`** (`$824`, `$30.53 CPA`), **`101`** (`$758`, `$30.31 CPA`).
  - Combined: **$11,185.12** spend, **294 purchases**, **$38.04 CPA** (`157.7% ROAS`, **+$6,454.88 net profit**).
- **Campaign `936`:** Scale cautiously after verifying attribution (see Section 5). Even excluding its 65 zero-click purchases, `936` delivers **$24.52 paid CPA** (`244.7% ROAS`, 118 paid purchases) - genuinely strong unit economics.

---

## 5. Data Quality & Tracking Caveats (Check Before Scaling)

Before scaling small campaigns (`916` / `936`), audit tracking and attribution settings:
- **Zero-click / $0-spend conversions:** **71 ads** recorded **76 purchases** (`7.0%` of all account purchases) with `Clicks = 0` and `Spent = $0`. This heavily inflates small-campaign metrics:
  - **Campaign `916`:** 8 of 24 purchases (`33.3%`) had `0` clicks (driving its unrealistic `51.3%` Click->Lead CR and `961.9%` ROAS). Do **not** scale `916` until attribution is audited.
  - **Campaign `936`:** 65 of 183 purchases (`35.5%`) had `0` clicks (likely 1-day view-through conversions, delayed attribution window, or organic leakage).
- **Unbilled ad fragmentation:** **207 ads (`18.1%` of total)** logged impressions with `$0` spend (0 clicks under CPC billing).
- **Missing dimensions:** Export lacks `Date` (cannot measure creative fatigue or weekly trends), `Placement`, and actual `Revenue` per order. Next step with engineering/BI is pulling daily cohort-level revenue (`D0 / D7 / D30 ROAS`) and verifying Pixel + CAPI deduplication (`event_id`).
