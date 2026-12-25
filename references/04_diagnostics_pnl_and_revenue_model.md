# 04 — Menu Engineering Matrix, Sales-vs-Weather Diagnostics & P&L Breakeven Model

This reference specifies the item-level Menu Engineering & Demographic Demand engine, the Daily Sales Attribution engine (hourly rainfall + state holidays + disruption events), the 5-Year Catchment Saturation Forecast, and the Revenue/P&L Breakeven Simulator.

---

## 1. Menu Engineering & Demographic Demand Portfolio Engine

For every item on the user's menu, evaluate both **Catchment Demand Fit** and **Unit Profit Economics**:

### A. Protein & Halal Reach Scoring
Detect protein from dish name (`Pork / Lard`, `Chicken`, `Beef`, `Lamb`, `Seafood / Fish`, `Egg / Vegetarian`, `Beverage / Dessert`) and apply Malaysian demographic dining affinity weights against the site's DOSM ethnic mix (`S_Malay`, `S_Chinese`, `S_Indian`, `S_Expat`):
- **Pork / Lard items**: `A_Malay = 0.00`, `A_Chinese = 0.94`, `A_Indian = 0.25`, `A_Expat = 0.72` (automatically flagged if Malay share ≥ 55%).
- **Beef items**: `A_Malay = 0.92`, `A_Chinese = 0.62`, `A_Indian = 0.12` (Hindu dietary sensitivity), `A_Expat = 0.88`.
- **Chicken / Seafood / Vegetarian (Halal / Pork-Free)**: Broad cross-ethnic reach (`0.82–0.96` across all demographics when JAKIM Halal; `0.55–0.65` Malay reach if unverified Pork-Free in Malay-majority areas).

### B. Item-Level Demand, Price Fit & Composite Portfolio Score
1. **Demand Score (`0–100`)**: Weighted combination of ethnic/halal protein reach (`55%`), persona alignment (`25%`), and local dish-archetype popularity (`20%`).
2. **Price Fit Score (`0–100`)**: Compares item price against the site's LPI-calibrated dish benchmark (`BaseDishPrice × LPI`) and DOSM per-meal spend budget.
3. **Overall Item Score (`0–100`)**:
   $$\text{OverallItemScore} = \text{round}\big(0.60 \times \text{DemandScore} + 0.40 \times \text{PriceFitScore}\big)$$
4. **Menu Engineering Classification**:
   - **Star**: `OverallItemScore ≥ 78` AND `GrossMarginPct ≥ 65%` (promote prominently, protect recipe consistency).
   - **Strong**: `OverallItemScore ≥ 70` AND `GrossMarginPct ≥ 58%` (reliable traffic builder; test RM 1–2 upsell combos).
   - **Price Adj (Plowhorse / Margin Leak)**: High demand (`DemandScore ≥ 72`) but low gross margin (`COGS% > 38%`) OR priced `> 10%` below LPI/competitor median → apply `Safe Price Increase` or re-engineer portion/garnish cost.
   - **Less Demand (Puzzle / Dog)**: `DemandScore < 58` (cultural mismatch, wrong price tier for catchment, or low-velocity SKU) → reposition, bundle, or prune to reduce prep waste.

### C. Item-Level vs. Flat COGS & Gross Margin Math
Always support **exact item-level ingredient cost (`RM`)** where provided, falling back to category-calibrated or user-specified flat `COGS%` (default `32%`):
- $\text{COGS\_Pct} = (\text{IngredientCostRm} / \text{SellingPriceRm}) \times 100$
- $\text{GrossProfitRm} = \text{SellingPriceRm} - \text{IngredientCostRm}$
- $\text{GrossMarginPct} = 100 - \text{COGS\_Pct}$
- Flag any main dish with `COGS% > 38%` (`GrossMargin < 62%`) as **Margin Alert** and any beverage with `COGS% > 24%` as **Beverage Margin Leak**.

---

## 2. Daily Sales Attribution Engine (Weather + Holidays + Disruptions)

When a user uploads a monthly Daily Sales CSV (`Date, Revenue_RM, Orders/Covers, DineIn_RM, Delivery_RM`), execute a 4-layer causal join rather than looking at raw revenue swings in isolation:

1. **Day-of-Week Baseline**: Compute separate median baselines for `Mon–Thu`, `Fri`, and `Sat–Sun` so weekday/weekend patterns don't distort anomaly detection.
2. **BKPP/JPM State Holiday & Replacement Day Join**:
   - Tag every date matching the outlet's Malaysian state holiday table (including Monday replacement holidays) and KPM school / university semester breaks.
   - Quantify `Holiday Lift / Dip %` vs. normal same-day-of-week baseline (office hubs typically drop `-35%` to `-60%` on public holidays; suburban/mall outlets rise `+15%` to `+40%`).
3. **Hourly Meal-Window Rainfall Join (Open-Meteo)**:
   - Fetch hourly precipitation for the exact outlet `(lat, lng)` across the CSV date span.
   - Sum rainfall specifically during **Lunch (`11:00–14:59`)** and **Dinner (`18:00–21:59`)**.
   - Compare **Rainy Meal-Window Days (`≥ 3.0 mm` during lunch or dinner)** vs. **Dry Days (`< 1.0 mm`)** to compute the outlet's empirical **Rain Sensitivity %** (e.g., *"Heavy lunch rain correlates with -22.4% dine-in sales and +18.1% GrabFood offset"*).
4. **Local Disruption Event Log Overlay**:
   - Overlay user-recorded mall events, roadworks, LRT/MRT disruptions, or nearby competitor grand openings/promos onto exact dates so management never mistakes an external one-off shock for a permanent menu problem.

---

## 3. Five-Year Catchment & Saturation Forecast Model (`Y1–Y5`)

Project 5-year compounding market health:
- **Population CAGR**: `3.4%` (Major Urban), `2.8%` (University/Student Hub), `2.4%` (Suburban/Regional)
- **Footfall CAGR**: `5.2%` (CBD Office), `4.8%` (Major Urban), `3.6%` (Suburban)
- **Dining Spend CAGR**: `3.8%` (disposable income & menu inflation)
- **F&B Venue Supply CAGR**: `5.2%` (CBD Office), `4.4%` (Major Urban), `3.6%` (Suburban)
- **Healthy Equilibrium Benchmark**: `1,200` unique daily patrons per F&B venue (`SaturationIndex = 60`):
  $$\text{SaturationIndex}_t = \text{clamp}_{[20, 99]}\left(\text{round}\left(\frac{\text{EstVenues}_t \times 1200}{\text{TotalUniqueCatchment}_t} \times 60\right)\right)$$
- **Market Capacity Classification**:
  - `Underserved`: `< 0.70` venues per 1,000 patrons
  - `Equilibrium`: `0.70 – 1.05` venues per 1,000 patrons
  - `Saturated`: `1.06 – 1.35` venues per 1,000 patrons
  - `Over-Supplied`: `> 1.35` venues per 1,000 patrons

---

## 4. Revenue Simulator, Breakeven & 3×3 Sensitivity Matrix

Use this exact financial engine for both **Single-Site Feasibility** and **Site A vs. Site B Head-to-Head Comparison**:

1. **Blended Daily Seat Turns**:
   $$\text{BlendedDailyTurns} = \frac{5 \cdot \text{WeekdayTurns} + 2 \cdot \text{WeekendTurns}}{7} \times \left(\frac{\text{OccupancyPct}}{85}\right)$$
2. **Daily Dine-In Covers**:
   $$\text{DailyDineInCovers} = \text{round}\big(\text{Seats} \times \text{BlendedDailyTurns}\big)$$
3. **Daily & Monthly Revenue**:
   $$\text{DailyDineInRevenue} = \text{DailyDineInCovers} \times \text{AvgCheckRm}$$
   $$\text{TotalDailyRevenue} = \text{DailyDineInRevenue} \times \left(1 + \frac{\text{DeliveryBoostPct}}{100}\right)$$
   $$\text{MonthlyRevenue} = \text{TotalDailyRevenue} \times 30$$
4. **Operating Expense & Net Profit**:
   - $\text{COGS} = \text{MonthlyRevenue} \times (\text{CogsPct} / 100)$ *(typical Malaysian F&B target: `28%–34%`)*
   - $\text{Labor} = \text{MonthlyRevenue} \times (\text{LaborPct} / 100)$ *(typical target: `18%–24%`)*
   - $\text{Utilities & Other OpEx} = \text{MonthlyRevenue} \times 0.08$ *(8% benchmark covering TNB/water, packaging, POS, maintenance)*
   - $\text{Rent-to-Revenue Ratio} = (\text{MonthlyRent} / \text{MonthlyRevenue}) \times 100$ *(healthy target: `≤ 10–12%` shoplot, `≤ 15–18%` prime mall)*
   - $\text{MonthlyNetProfit} = \text{MonthlyRevenue} - (\text{COGS} + \text{Labor} + \text{MonthlyRent} + \text{UtilitiesAndOtherOpEx})$
5. **Break-Even Daily Covers**:
   $$\text{ContributionMarginRatio} = 1 - \frac{\text{CogsPct} + \text{LaborPct} + 8}{100}$$
   $$\text{BreakEvenCoversPerDay} = \left\lceil \frac{\text{MonthlyRent} / 30}{\text{AvgCheckRm} \times \text{ContributionMarginRatio}} \right\rceil$$
6. **3×3 Sensitivity Matrix**:
   - Cross **Average Check** (`0.90× Conservative`, `1.00× Base`, `1.10× Growth`) × **Daily Seat Turns** (`0.90×`, `1.00×`, `1.10×`) to show exact Monthly Net Profit (RM) and Margin (%) across all 9 scenarios so operators see downside rent-trap risk immediately.
