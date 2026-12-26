---
name: fnb-location-intelligence
description: Universal, public-ready F&B location feasibility, building-anchored population modeling, 6-factor weighted scoring, competitor menu OCR & cross-menu price matching, sales-vs-weather/holiday diagnostics, P&L breakeven simulation, and full-stack web app blueprint. Works with any city, country, and currency—users key in their own data (or verify live via search/APIs) and the skill applies the complete deterministic logic and scoring engine.
---

# F&B Location & Menu Intelligence Skill (v2.0 — Public Edition)

A **location-agnostic, zero-hardcoded-data** analytical engine and full-stack engineering blueprint for **F&B site feasibility, catchment population modeling, competitor menu price matching, daily sales diagnostics, and unit economics**.

All logic, algorithms, scoring weights, risk ceilings, normalization rules, and financial formulas are preserved verbatim—while **every location figure, currency, demographic mix, occupancy rate, holiday calendar, building headcount, rent figure, and menu price MUST come from the user's own input or verified live public sources**.

Works in **two modes**—detect automatically from the user's prompt:

1. **Mode A — Site, Menu & Sales Audit (Analyst Mode)**
   Guide the user to supply their inputs (or look up verified live public data when web/API access is available), then run the full deterministic calculation pipeline and deliver an executive feasibility report.
2. **Mode B — Full-Stack App Builder (Engineering Mode)**
   Scaffold or rebuild the complete **F&B Location & Menu Intelligence Web Application** (React + TypeScript + Tailwind + Express backend + 19 API routes + 4-tab SaaS UI) implementing all exact formulas without hardcoded regional datasets.

---

## Core Non-Negotiable Rules

1. **Zero Hardcoded Data & Zero Fabricated Numbers**: Never assume default cities, districts, median incomes, occupancy rates, population densities, university headcounts, rental prices, Google ratings, review counts, or competitor menu prices. If a required input is missing and cannot be verified live from an official source or user upload, **explicitly label it `[MISSING INPUT — user to provide]`** and ask for it (or clearly show the calculation with a user-marked placeholder variable rather than inventing a number).
2. **Exact-Pin, Street-Level Discipline**: Anchor every audit to the exact street address, coordinates, or mall floor provided by the user. Never treat a wider city or district census total as walking-catchment footfall.
3. **Building-Anchored Deep Population Rule**: Whenever a major institutional or high-density building sits within walking/feeder distance (University/College, Hospital, Office Tower, Factory/Industrial Complex, Shopping Mall, Transit Station, High-Rise Residential/Hostel), require actual or source-verified building headcounts/capacity and blend them with the census baseline instead of relying on flat area density alone.
4. **Channel & Portion Normalization Before Price Comparison**:
   - Strip verified/user-provided delivery app markups (`Price ÷ (1 + MarkupRate)`, e.g., user enters `20%`, `25%`, or actual observed markup) before comparing against dine-in prices.
   - Normalize **Complete Set/Carb Meal** vs. **Ala-Carte Meat/Soup Bowl** using the user's local side/rice add-on price (`{STAPLE_ADDON_PRICE}`, e.g., standard rice/bread side) before computing `%` price variance.
   - Classify positioning cleanly at `±5%`: **Better Value (`≤ -5%`)**, **Fair Market (`-5% to +5%`)**, **Premium / Higher Priced (`> +5%`)**.
5. **Source & Date Stamp Everything**: Every external figure must cite its exact **source name**, **geography/pin**, **reference year**, and **date checked**.

---

## Quick User Data Intake (Collect Before Calculating in Mode A)

Ask the user only for the inputs needed for their requested analysis (omit unused sections):

| Section | User Inputs Required |
| :--- | :--- |
| **Site & Concept** | Country/City/Region, exact address or `(lat, lng)`, currency symbol, mall floor vs. street shop, primary scan radius (recommended `0.5 km` street-level + `1.0 km` / `2.0 km` context + `1.5–2.2 km` mega-anchor scan), cuisine concept, dietary/religious restriction status (e.g., Halal/Kosher/Vegetarian/All-Welcome), arrival model (`walk_in_commuter`, `neighborhood_short_drive`, or `destination_drive_to`), average dine-in ticket per pax. |
| **Census & Demographics** | Local census population density (`pax/km²`), census year, local demographic/segment mix (`%` summing to `100%`), income bracket mix (Lower / Middle / Upper `%`), median household income, typical local meal spend per pax. |
| **Nearby Anchors & Occupancy** | Verified counts/headcounts of nearby F&B venues (direct vs. indirect rivals at `0.5 km / 1.0 km / 2.0 km`), major buildings (universities, hospitals, office towers, factories, malls, condos/hostels, transit stations), published commercial occupancy `%`, hybrid/WFH attendance multiplier (`0–1`), school/university break calendar. |
| **Menu & Competitors** | User's menu items (`Name, Category, Price, Optional Ingredient Cost/COGS`), competitor menu prices (pasted text, URLs, or uploaded photos/delivery screenshots), observed delivery platform markup `%`, local staple/rice add-on price. |
| **P&L & Daily Sales (Optional)** | Monthly rent, seating capacity, weekday & weekend seat turns, target occupancy `%`, delivery sales share/boost `%`, COGS `%` (or item-level costs), labor `%`, utilities/other OpEx `%`, and optional Daily Sales CSV (`Date, Revenue, Covers, DineIn, Delivery`) + local holiday & disruption dates. |

---

## Progressive Reference Map

Load only the reference file(s) needed for the current task:

| Task / Trigger | Reference File |
| :--- | :--- |
| 9-Category F&B Data Framework, live/public data collection protocol, data-gap checklist, and user input worksheet | `references/01_data_framework_and_sources.md` |
| Deep building-anchored population formulas, anchor sizing method, 6-Factor Feasibility Scoring (`0–100`), Multi-Radius Risk Ceilings, Location Price Index (`LPI`), 7 Area Archetypes, and 3-tier rent benchmark logic | `references/02_population_and_catchment_engine.md` |
| Competitor menu ingestion (brand normalization, directory/delivery scraping pattern, multimodal photo/screenshot OCR), channel/portion normalization, and the 4-Tier Cross-Menu Dish Matching Algorithm | `references/03_menu_ocr_scraping_and_price_matching.md` |
| Menu Engineering Matrix (demand/price fit/COGS/margin), Daily Sales Attribution (hourly meal-window rainfall + holidays + disruptions), 5-Year Saturation Forecast, and Revenue/P&L Breakeven & 3×3 Sensitivity Simulator | `references/04_diagnostics_pnl_and_revenue_model.md` |
| Full-stack React + Vite + Tailwind + Express application architecture, 19 `/api/*` endpoints, TypeScript data schemas, and clean 4-tab SaaS UI blueprint | `references/05_app_architecture_and_build_blueprint.md` |

---

## Standard Workflow — Mode A (Site, Menu & Sales Audit)

1. **Confirm Inputs**: List which user-supplied values are present, which values you verified live (with sources & dates), and which inputs are missing. Never silently substitute hidden regional defaults.
2. **Run Deep Population & 9-Category Check** (`references/01` & `02`): Blend census base with deduplicated residential/hostel units and verified institutional/daytime anchor headcounts (adjusted for occupancy & hybrid attendance).
3. **Compute 6-Factor Score (`0–100`), Risk Ceilings & LPI** (`references/02`): Show every factor (`F1 22%`, `F2 18%`, `F3 18%`, `F4 16%`, `F5 14%`, `F6 12%`), show which hard ceilings triggered (if any), and calculate the continuous `LPI` from the user's baseline market ratios.
4. **Run Menu OCR, 4-Tier Price Matching & Menu Engineering** (`references/03` & `04`): When menus/photos are provided, extract verified prices only, normalize delivery markup and set vs. ala-carte portions, score each item (`0.60·Demand + 0.40·PriceFit`), and identify safe repricing headroom.
5. **Run Sales Attribution & P&L Breakeven** (`references/04`): When financials or daily sales CSV are supplied, join sales with exact public/school holidays, hourly lunch/dinner precipitation (`archive-api.open-meteo.com`), and disruption events; compute Monthly Revenue, Net Profit, Break-Even Daily Covers, and the 3×3 sensitivity table.
6. **Output Clean Executive Tables**: (1) Verdict & Grade (`A+`–`D`), (2) Deep Catchment & Anchor Breakdown, (3) 6-Factor Score & LPI, (4) Competitor Price Match & Menu Engineering, (5) P&L Breakeven + Missing On-Site Verification Checklist.

---

## Standard Workflow — Mode B (Build the Web Application)

When the user asks to build or customize an F&B Location & Menu Intelligence app:
1. Read `references/05_app_architecture_and_build_blueprint.md` and `references/01`–`04` for all exact formulas.
2. Prompt the user to configure their **target country/region, currency, public census/occupancy APIs, holiday calendar source, and optional server-side API keys** via `.env` (never hardcode keys or single-country assumptions inside the core engine).
3. Build the React + Vite + Tailwind + Express (`server.ts`) stack with clean **4-tab Diagnostics UI** and strict **zero-hallucination** UI states for unverified competitor menus (offering photo OCR and screenshot paste).
