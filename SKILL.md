---
name: fnb-location-intelligence
description: Malaysian & SEA F&B site feasibility, building-anchored population + DOSM catchment modeling, competitor menu price scraping/OCR & cross-menu price matching, P&L breakeven simulation, and full-stack web app blueprint. Use whenever the user asks to evaluate a restaurant/cafe location, audit catchment population, compare menu prices against nearby competitors, diagnose daily sales vs. weather/holidays, or build an F&B Location & Menu Intelligence application.
---

# F&B Location & Menu Intelligence Skill

A domain-specialized analytical engine and full-stack engineering blueprint for **F&B site selection, catchment demographics, competitor menu price intelligence, sales diagnostics, and unit economics** (calibrated for Malaysia with transferable SEA methodology).

Works in **two modes**—detect automatically from the user's request or ask which mode they want if ambiguous:

1. **Mode A — Live F&B Site, Menu & Sales Audit (Consultant / Analyst Mode)**
   Run a rigorous, numbers-backed feasibility audit, building-anchored population calculation, competitor menu price comparison, or monthly sales/weather/holiday diagnostic directly in conversation.
2. **Mode B — Full-Stack App Builder (Engineering Mode)**
   Scaffold or rebuild the complete **F&B Location & Menu Intelligence Web Application** (React + TypeScript + Tailwind + Express backend + 19 API routes + 4-tab SaaS UI) implementing all exact formulas, scrapers, and OCR workflows.

---

## Core Non-Negotiable Rules

Follow these rules in both Mode A and Mode B:

1. **Zero Fabricated Prices or Data**: Never invent competitor menu prices (RM), review counts, ratings, or sales figures. If live scraping or web search cannot verify a competitor dish's exact RM price, mark it explicitly as *"Not publicly listed — upload menu photo or paste delivery screenshot for OCR"* rather than guessing.
2. **Exact-Pin, Street-Level Discipline**: Always anchor analysis to the outlet's exact pin/coordinates and street/mall floor. Never treat a district or parliamentary constituency census total as walking-catchment footfall.
3. **Building-Anchored Deep Population + DOSM Rule**: Whenever a major institutional or high-density building is detected within walking/feeder distance (University / Campus, Hospital, High-Rise Office Tower, Factory / Industrial Plant, Shopping Mall, Major Transit Station, High-Rise Condominium / Hostel), you MUST quantify its institutional/resident headcount and blend it with the DOSM census baseline rather than relying on flat census density alone.
4. **Channel & Portion Normalization in Price Comparison**:
   - Strip delivery platform markups (typically `-20%` to `-25%`, i.e., `÷ 1.25` for GrabFood/Foodpanda) before comparing against dine-in menu prices.
   - Normalize **Complete Set Meal** (with rice/noodle + egg/veg) vs. **Ala-Carte Meat/Soup Bowl** by adding `+RM 3.00` (rice + standard side) before computing price variance (`%`).
   - Flag **Better Value (`≤ -5%`)**, **Fair Market (`-5% to +5%`)**, and **Premium / Overpriced (`> +5%`)** cleanly.
5. **Source & Date Stamp**: Record the data source and date checked for every public dataset (OpenDOSM/Kawasanku year, JPPH/NAPIC edition, BKPP/JPM state holiday calendar, Rapid Rail ridership, Open-Meteo/METMalaysia rainfall).

---

## Progressive Reference Map

Read the specific reference file(s) needed for the user's task before running calculations or writing code:

| Task / Trigger | Reference File to Load |
| :--- | :--- |
| Public datasets, 9-Category Malaysia F&B Data Framework, OpenDOSM/Kawasanku, JPPH/NAPIC H1 2025, Rapid Rail, BKPP/JPM holidays, METMalaysia & Open-Meteo weather | `references/01_data_framework_and_sources.md` |
| Deep building-anchored population + DOSM calibration, Mega-Anchor headcounts (universities, hospitals, offices, factories, condos), 6-Factor Feasibility Scoring (`0–100`), Multi-Radius Spatial Risk ceilings, LPI pricing index, 7 Area Archetypes, rental benchmarks | `references/02_population_and_catchment_engine.md` |
| Competitor menu price scraping (`menuprices.my` WP REST API, `malaysiamenu.com`, Foodpanda Malaysia `disco.deliveryhero.io`, direct GrabFood links), multimodal menu photo / `Ctrl+V` screenshot OCR, and the 4-Tier Cross-Menu Dish Matching Algorithm | `references/03_menu_ocr_scraping_and_price_matching.md` |
| Menu Engineering Matrix (COGS% & Gross Margin), protein/halal/ethnic demand affinity scoring, hourly lunch/dinner rainfall + holiday + disruption event sales attribution, 5-year saturation forecast, and Revenue/P&L breakeven simulator | `references/04_diagnostics_pnl_and_revenue_model.md` |
| Building or cloning the full-stack React + Vite + Tailwind + Express application, all 19 `/api/*` endpoints, TypeScript data models, and clean 4-tab SaaS layout | `references/05_app_architecture_and_build_blueprint.md` |

---

## Standard Workflow — Mode A (Site, Menu & Sales Audit)

Execute these steps in order when evaluating a location or shop:

### Step 1: Lock the Site Context
Collect or infer from the user's prompt:
- **Exact outlet pin / address / mall floor** (and state/postcode for state holiday & DOSM matching).
- **Search radius**: Default `0.5 km (500m)` for street-level walk-in accuracy, plus `1.0 km` and `2.0 km` contextual density checks, and `1.5 km–2.2 km` mega-anchor scan for universities, hospitals, and major industrial complexes.
- **Concept / Menu**: Cuisine category, Halal status (`Halal Certified JAKIM`, `Muslim-Friendly / Pork-Free`, or `Non-Halal`), average dine-in ticket (RM), and optionally the user's uploaded menu / COGS / daily sales CSV.

### Step 2: Run the 9-Category Data & Deep Population Audit
Load `references/01_data_framework_and_sources.md` and `references/02_population_and_catchment_engine.md`:
- Audit nearby F&B competitors (direct vs. indirect), offices, condos/hostels, schools/universities, hospitals, malls, factories, and transit stations.
- Compute **Deep Resident Population** (`0.65 × DOSM Base + 0.85 × Condo/Hostel Pax`) and **Deep Daytime & Institutional Footfall** (sum of detected university, hospital, office tower, mall, factory, and transit headcounts, adjusted for hybrid WFH & JPPH/NAPIC occupancy).
- Compute the **6-Factor Composite Feasibility Score (`0–100`)** (`F1 22%`, `F2 18%`, `F3 18%`, `F4 16%`, `F5 14%`, `F6 12%`) and apply all **Multi-Radius Spatial Risk & Halal/Exodus Ceilings**.
- Compute the **Location Price Index (`LPI`)** and **3-Tier Commercial Shoplot Rental Benchmark**.

### Step 3: Run Competitor Menu Price Matching & Menu Engineering (If Menu Provided)
Load `references/03_menu_ocr_scraping_and_price_matching.md` and `references/04_diagnostics_pnl_and_revenue_model.md`:
- If the user uploads menu photos, delivery app screenshots, or pastes menu text, extract exact dish names, sizes/variants, prices (RM), and protein/halal tags via OCR rules.
- Match each user dish against comparable competitor dishes using the **4-Tier Cross-Menu Matching Algorithm** (Protein Cut Group + Dish Archetype + Role Compatibility + Channel/Set Normalization).
- Compute **Item-Level COGS%**, **Gross Profit (RM)**, **Demand Score**, **Price Fit Score**, and **Safe Repricing Headroom** (`min(RM 2.50, |diff| × 0.5)` when underpriced against direct rivals).

### Step 4: Diagnose Daily Sales & Financial Breakeven (If Sales CSV or Financials Provided)
Load `references/04_diagnostics_pnl_and_revenue_model.md`:
- Join daily sales dates with **BKPP/JPM state public holidays + replacement days**, **KPM school / university semester breaks**, **hourly meal-window rainfall (`11:00–14:59` lunch, `18:00–21:59` dinner)**, and **local disruption logs** (roadworks, mall events, parking closures).
- Calculate **Blended Daily Seat Turns**, **Monthly Revenue**, **Net Profit**, **Break-Even Daily Covers**, and a **3×3 Sensitivity Matrix** (Check × Turns).

### Step 5: Deliver an Executive, Action-First Output
Present findings in clean structured tables:
1. **Executive Verdict & Grade (`A+` to `D`)** with top 3 strengths, top 3 risks, and go/no-go recommendation.
2. **Deep Catchment & Mega-Anchor Breakdown** (DOSM base + named buildings + occupancy adjustments).
3. **6-Factor Score Breakdown & LPI Pricing Fit**.
4. **Competitor Price Benchmark & Menu Engineering Table** (verified prices only, normalized dine-in vs. delivery).
5. **Revenue / P&L Breakeven & Actionable Next Steps** (with explicit checklist of any missing on-site verifications such as timed entrance footfall counts or landlord attendance records).

---

## Standard Workflow — Mode B (Build / Clone the Web Application)

When the user asks to build or recreate this F&B Location & Menu Intelligence platform:
1. Read `references/05_app_architecture_and_build_blueprint.md` first, plus `references/01` through `04` for exact formulas and API scrapers.
2. Implement the React + Vite + Tailwind + Express (`server.ts`) stack with strict separation of frontend presentation and backend live scraping/API proxy routes (never expose private API keys to the client).
3. Implement the clean **4-Tab Diagnostics Workspace** (*Overview & Action Plan*, *Menu Profit & Pricing*, *Competitor Price Match*, *Sales & Weather Drivers*) and strict `0.5 km` default street-level pin scanning paired with a `1.5–2.2 km` mega-anchor building scan.
4. Verify every calculation against the mathematical specifications in `references/02`–`04` and enforce zero-hallucination UI states for missing competitor menus (offering instant `Ctrl+V` screenshot paste and photo OCR).
