# 04 — Menu Engineering Matrix, Sales-vs-Weather Diagnostics & P&L Breakeven Model

This reference specifies the universal item-level **Menu Engineering & Demand Portfolio Engine**, the **Daily Sales Attribution Engine** (hourly weather + holidays + disruptions), the **5-Year Catchment Saturation Forecast**, and the **Revenue/P&L Breakeven & 3×3 Sensitivity Simulator**.

All currency amounts, target cost percentages, trading windows, and operating parameters are supplied by the user.

---

## 1. Menu Engineering & Demographic Demand Portfolio Engine

Evaluate every menu item across **Catchment Demand Fit** and **Unit Profit Economics**:

### A. Protein / Dietary Reach Scoring
Detect protein or dietary attributes from each item's name/tags (e.g., pork, beef, poultry, lamb, seafood, vegetarian/vegan, dairy, alcohol, beverage, dessert) and compute weighted reach across the user's demographic segments:
$$\text{ItemReach} = \sum_{k} (S_k \cdot A_{k,\text{item}})$$
where $S_k$ is segment share from user census data and $A_{k,\text{item}} \in [0, 1]$ reflects actual local dietary acceptance (setting `0.00` for prohibited items within strict dietary segments and flagging any dish whose majority-exclusion risk is high).

### B. Item-Level Demand, Price Fit & Composite Portfolio Score
1. **Demand Score (`0–100`)**: Weighted combination of demographic/dietary reach (`55%`), persona alignment (`25%`), and local dish-archetype popularity (`20%`).
2. **Price Fit Score (`0–100`)**: Compares selling price against the site's LPI-calibrated benchmark (`BaseDishPrice × LPI`) and user's local average meal budget.
3. **Overall Item Score (`0–100`)**:
   $$\text{OverallItemScore} = \text{round}\big(0.60 \times \text{DemandScore} + 0.40 \times \text{PriceFitScore}\big)$$
4. **Menu Engineering Classification** (thresholds adjustable by user cuisine model):
   - **Star**: `OverallItemScore ≥ 78` AND `GrossMarginPct ≥ TargetHighMargin` *(default guide: `65%`)* — feature prominently & protect consistency.
   - **Strong**: `OverallItemScore ≥ 70` AND `GrossMarginPct ≥ TargetCoreMargin` *(default guide: `58%`)* — reliable traffic driver; test side/drink bundles.
   - **Price Adj (Plowhorse / Margin Leak)**: High demand (`DemandScore ≥ 72`) but **above** user's food cost alert threshold (default guide: `COGS% > 38%` food / `> 24%` beverage) OR priced `> 10%` below LPI/competitor median — reprice safely or re-engineer portion/cost.
   - **Less Demand (Puzzle / Dog)**: `DemandScore < 58` — dietary/price mismatch or weak velocity; reposition, bundle, or prune to reduce prep waste.

### C. Item-Level vs. Flat COGS & Gross Margin Math
Use exact **item-level ingredient cost** wherever supplied by the user, falling back only to the **user's specified flat category COGS%** (never silently assuming a cost if the user hasn't confirmed one):
- $\text{COGS\_Pct} = (\text{IngredientCost} / \text{SellingPrice}) \times 100$
- $\text{GrossProfit} = \text{SellingPrice} - \text{IngredientCost}$
- $\text{GrossMarginPct} = 100 - \text{COGS\_Pct}$

---

## 2. Daily Sales Attribution Engine (Weather + Holidays + Disruptions)

When the user uploads a Daily Sales CSV (`Date, Revenue, Covers, DineIn_Revenue, Delivery_Revenue`), execute a 4-layer causal join:

1. **Day-of-Week Baseline**: Compute separate median baselines by trading pattern (e.g., regular weekday, peak weekday/Friday, weekend) so natural day-of-week variance is never misread as an anomaly.
2. **Public Holiday, Substitute Day & Academic Break Join**:
   - Tag every date matching the user's state/regional holiday list (including weekend replacement holidays) and school/university semester breaks.
   - Quantify `Lift / Dip %` relative to the matching day-of-week median baseline (office hubs typically drop on holidays while residential/mall hubs often rise; quantify from the user's actual CSV rather than assuming).
3. **Hourly Meal-Window Rainfall Join (Open-Meteo)**:
   - Fetch hourly precipitation at the outlet's exact `(lat, lng)` and timezone across the CSV date span.
   - Sum rainfall specifically during the **user's Lunch window** (e.g., `11:00–14:59`) and **Dinner window** (e.g., `18:00–21:59`).
   - Compare **Rainy Meal-Window Days** (e.g., `≥ 3.0 mm`) against **Dry Days** (`< 1.0 mm`) to measure the outlet's **empirical Dine-In Rain Sensitivity %** and **Delivery Offset %**.
4. **Local Disruption & Event Log Overlay**:
   - Overlay user-logged roadworks, mall events, transit outages, parking closures, or rival openings/promotions so external one-off shocks are separated from underlying menu/service performance.

---

## 3. Five-Year Catchment & Saturation Forecast Model (`Y1–Y5`)

Use the **user's supplied local CAGR assumptions** (or explicitly labeled scenario placeholders if unavailable) to project 5-year compounding market capacity:

- Inputs: `g_pop` (Population CAGR), `g_foot` (Footfall CAGR), `g_spend` (Dining Spend CAGR), `g_venue` (F&B Venue Supply CAGR), `EquilibriumPatronsPerVenue` *(user-calibratable reference benchmark, e.g., `1,200` daily unique patrons per venue = index `60`)*.
- **Unique Daily Catchment**:
  $$\text{TotalUniqueCatchment}_t = \text{ResidentPop}_t + \max\big(0,\ \text{DaytimePop}_t - \text{ResidentPop}_t\big)$$
- **Saturation Index (`20–99`)**:
  $$\text{SaturationIndex}_t = \text{clamp}_{[20, 99]}\left(\text{round}\left(\frac{\text{EstVenues}_t \times \text{EquilibriumPatronsPerVenue}}{\text{TotalUniqueCatchment}_t} \times 60\right)\right)$$
- **Market Capacity Classification (Venues per 1,000 Unique Daily Patrons)**:
  - `Underserved`: `< 0.70`
  - `Equilibrium`: `0.70 – 1.05`
  - `Saturated`: `1.06 – 1.35`
  - `Over-Supplied`: `> 1.35`

---

## 4. Revenue Simulator, Breakeven & 3×3 Sensitivity Matrix

Every input is **supplied by the user** (use for both **Single Site** and **Site A vs. Site B** comparison):

1. **Blended Daily Seat Turns**:
   $$\text{BlendedDailyTurns} = \frac{5 \cdot \text{WeekdayTurns} + 2 \cdot \text{WeekendTurns}}{7} \times \left(\frac{\text{OccupancyPct}}{85}\right)$$
   *(If operating days per week differ, substitute `N_weekday` and `N_weekend` divided by total open days.)*
2. **Daily Dine-In Covers**:
   $$\text{DailyDineInCovers} = \text{round}\big(\text{Seats} \times \text{BlendedDailyTurns}\big)$$
3. **Daily & Monthly Revenue**:
   $$\text{DailyDineInRevenue} = \text{DailyDineInCovers} \times \text{AvgCheck}$$
   $$\text{TotalDailyRevenue} = \text{DailyDineInRevenue} \times \left(1 + \frac{\text{DeliveryBoostPct}}{100}\right)$$
   $$\text{MonthlyRevenue} = \text{TotalDailyRevenue} \times \text{OperatingDaysPerMonth}$$ *(typically `30`)*
4. **Operating Expense & Net Profit**:
   - $\text{COGS} = \text{MonthlyRevenue} \times (\text{CogsPct} / 100)$
   - $\text{Labor} = \text{MonthlyRevenue} \times (\text{LaborPct} / 100)$
   - $\text{Utilities & Other OpEx} = \text{MonthlyRevenue} \times (\text{OtherOpExPct} / 100)$ *(ask user; if unknown, clearly label an explicit placeholder assumption before computing)*
   - $\text{Rent-to-Revenue Ratio} = (\text{MonthlyRent} / \text{MonthlyRevenue}) \times 100$
   - $\text{MonthlyNetProfit} = \text{MonthlyRevenue} - (\text{COGS} + \text{Labor} + \text{MonthlyRent} + \text{UtilitiesAndOtherOpEx})$
5. **Break-Even Daily Covers**:
   $$\text{ContributionMarginRatio} = 1 - \frac{\text{CogsPct} + \text{LaborPct} + \text{OtherOpExPct}}{100}$$
   $$\text{BreakEvenCoversPerDay} = \left\lceil \frac{\text{MonthlyRent} / \text{OperatingDaysPerMonth}}{\text{AvgCheck} \times \text{ContributionMarginRatio}} \right\rceil$$
6. **3×3 Sensitivity Matrix**:
   - Cross **Average Check** (`0.90× Conservative`, `1.00× Base`, `1.10× Growth` — or user overrides) × **Daily Seat Turns** (`0.90×`, `1.00×`, `1.10×`) to show **Monthly Net Profit** and **Net Margin %** across all 9 scenarios.
