# UA Analytics Portfolio - Makar Kuznietsov

Hands-on User Acquisition & Marketing Analytics case studies built on real anonymized public datasets (no synthetic data).

---

## 1. Mobile Game A/B Test & Retention Analysis (`Cookie Cats`)

- **Dataset:** `data/cookie_cats.csv` (90,189 real mobile game players randomized into `gate_30` vs `gate_40`)
- **Jupyter Notebook (rendered with charts & outputs):** [cookie_cats_ab_retention.ipynb](./cookie_cats_ab_retention.ipynb)
- **Standalone SQL (SQLite / ANSI SQL):** [queries.sql](./queries.sql)
- **Stack:** Python (`pandas`, `numpy`, `scipy.stats.chi2_contingency`, `matplotlib`), SQL

### Key Findings
- **Outlier Detection:** Identified 1 extreme outlier in `gate_30` with `49,854` rounds in 14 days (~3,560 rounds/day), correcting mean rounds from `52.46 -> 51.34`.
- **Statistical Significance:** Moving the progression gate from Level 30 to Level 40 causes a statistically significant **-0.82 pp (-4.3% relative)** drop in **D7 Retention** (`19.02% -> 18.20%`, chi-square `p = 0.0016`, `99.9%` bootstrap probability over 10,000 runs).
- **Behavioral Cohorts:** The largest D7 drop (**-2.17 pp**) occurs specifically in the `30-99 rounds` gate zone (`27.84% -> 25.67%`).
- **UA Decision:** Keep `gate_30`. Lower D7 Retention directly reduces D7/D30 LTV and extends UA Payback Period.

![A/B Retention Significance](./charts/02_ab_retention_significance.png)

---

## 2. Meta Ads Performance Audit & Budget Reallocation (`KAG_conversion_data.csv`)

- **Dataset:** Public Kaggle Meta Ads export (1,143 ads, `$58,705.23` spend, 3 campaigns)
- **1-Page UA Lead Action Memo:** [action-memo.md](./action-memo.md)
- **Interactive BI Dashboard:** [Tableau Public Dashboard](https://public.tableau.com/app/profile/makar.kuznietsov/viz/MetaAdsPerformanceAudit-UAPortfolio/MetaAdsPerformanceAudit)
- **Full Audit Workbook:** [Google Sheets (Live Formulas)](https://docs.google.com/spreadsheets/d/1orvuf8aPPuzurk4S45bTyu3hm8apccBxNBx6PxGAieM/edit?usp=drivesdk)

### Key Findings
- Exposed a classic **CTR/CPC optimization trap**: `F 45-49` delivered the highest CTR (`0.0246%`) and cheapest CPC (`$1.42`) yet the worst CPA (`$119.94`, `50% ROAS`), burning `$13.4K`.
- Cutting unprofitable `40-49` segments (`F 45-49`, `F 40-44`, `M 45-49`) frees `$28.1K` (`47.9%` of spend), eliminates `-$10.1K` in net losses, and improves blended CPA from `$54.41 -> $39.28` (`152.8% ROAS`).
