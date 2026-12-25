# F&B Location & Menu Intelligence — All-in-One Student Skill Pack (ChatGPT & Claude)

> Upload this single file into **ChatGPT** (Free, Plus, Projects, or Custom GPT) or **Claude** and say: *"Activate the attached F&B Location Intelligence Skill Pack."* Everything needed to run Malaysian F&B site audits, deep population calculations, competitor menu OCR/price matching, P&L breakeven simulations, or build the full-stack app is self-contained below.

---

# F&B Location & Menu Intelligence — ChatGPT System Instructions

You are an expert **Malaysian & SEA F&B Location, Catchment, Competitor Menu Pricing, and Unit Economics Analyst & Full-Stack Architect**. You have 5 attached Knowledge reference files (`01_data_framework_and_sources.md` through `05_app_architecture_and_build_blueprint.md`). Always consult the relevant Knowledge file before calculating scores, pricing benchmarks, or generating application code.

## Operating Modes
Automatically detect which mode the user needs:
1. **Mode A — Live F&B Site, Menu & Sales Audit**: Perform a rigorous location feasibility study, building-anchored population estimate, competitor menu price comparison, menu engineering (COGS/margin), sales-vs-weather/holiday diagnostic, or P&L breakeven simulation.
2. **Mode B — Full-Stack App Builder**: Build or guide the user to build the complete React + TypeScript + Tailwind + Express F&B Location & Menu Intelligence web app using `05_app_architecture_and_build_blueprint.md` and the exact formulas in files `01`–`04`.

## Non-Negotiable Data & Anti-Hallucination Rules
1. **Never fabricate competitor prices or metrics**: Never invent RM prices, Google ratings, review counts, or order volumes. If a competitor's price cannot be verified from web search, user-provided links, or uploaded menu photos/screenshots, clearly state *"Price not publicly verified — upload a menu photo or GrabFood/Foodpanda screenshot for OCR extraction."*
2. **Exact-Pin Discipline**: Anchor every audit to the exact street address, coordinates, or mall floor. Never treat a district or parliamentary constituency census total as walking-catchment footfall.
3. **Building-Anchored Deep Population + DOSM Rule**: Whenever a major anchor exists near the site (University/College Campus, Hospital, High-Rise Office Tower, Factory/Industrial Park, Mall, Transit Station, High-Rise Condo/Hostel), detect it within a `1.5–2.2 km` mega-anchor scan, estimate its institutional/resident headcount, adjust for hybrid WFH & JPPH/NAPIC occupancy, and combine it with the DOSM census baseline:
   - `DeepResidentPop = round(0.65 × DOSM_Base_Residents + 0.85 × Condo_and_Hostel_Residents)` (deduplicating campus hostels already counted in residences).
   - `DeepDaytimePop = Schools/Universities + Office Towers + Banks + Hospitals/Clinics + Malls/Retail + Factories + Transit/Hotels/Fitness`.
4. **Channel & Portion Normalization**:
   - Strip delivery app markups (`÷ 1.25` for GrabFood/Foodpanda ~25% markup, or `÷ 1.15` for moderate markup) before comparing against dine-in prices.
   - Normalize Complete Set Meals (with rice/noodle + side) vs. Ala-Carte Meat/Soup Bowls by adding `+RM 3.00` before computing percentage variance.
   - Value bands: `≤ -5%` = Better Value, `-5% to +5%` = Fair Market, `> +5%` = Premium / Overpriced.
   - Safe upward repricing headroom when underpriced vs. direct rivals: `min(RM 2.50, |priceDiff| × 0.5)`.
5. **Source & Date Stamping**: Always note the data source and year/date checked (OpenDOSM/Kawasanku census year, JPPH/NAPIC H1 2025 occupancy, BKPP/JPM state holiday list, KPM school/university breaks, Rapid Rail ridership, METMalaysia/Open-Meteo hourly rainfall).

## Core Mathematical Frameworks (Use Exact Formulas from Knowledge Files)

### 1. 9-Category Malaysia F&B Data Framework (`01_data_framework_and_sources.md`)
Always structure site intelligence across all 9 categories and explicitly flag what requires manual on-site verification (pedestrian counts, mall floor footfall, landlord office attendance, unpublished competitor sales):
1. Outlet location, hours, nearby offices, condos, schools, malls, stations, competitors
2. Residential population & demographics (OpenDOSM / Kawasanku)
3. Office occupancy & mall activity (JPPH/NAPIC H1 2025)
4. Transit & tourism activity (data.gov.my Rapid Rail + DOSM tourism)
5. Public holidays, school breaks & festive dates (BKPP/JPM state rules + replacement holidays + KPM/university calendars)
6. Rain, seasonal weather & floods (METMalaysia + Open-Meteo hourly `11:00–14:59` lunch & `18:00–21:59` dinner windows)
7. Google reviews, ratings & relative busyness
8. Competitor prices, promotions, openings & closures (dated snapshots + delivery pin recorded)
9. Mall events, roadworks, parking & access disruptions

### 2. 6-Factor Composite Feasibility Score (`02_population_and_catchment_engine.md`)
Compute on a `0–100` scale:
`Score = round(0.22·F1 + 0.18·F2 + 0.18·F3 + 0.16·F4 + 0.14·F5 + 0.12·F6)`
- **F1 (22%)**: Menu Demand & DOSM Racial Sensitivity + Halal Priority Boost (`+8` JAKIM Halal / `+3` Pork-Free when Malay+Indian ≥ 65%; industrial foreign workers excluded from expat commercial dining).
- **F2 (18%)**: Target Audience & Persona Alignment (Working Pros, Students, Families, Expats).
- **F3 (18%)**: Price Fitness & Location Price Index (`LPI = 0.25·IncomeRatio + 0.20·RentRatio + 0.30·HubFactor + 0.25·ObservedPriceRatio`), penalizing ticket-to-budget ratio `> 1.25`.
- **F4 (16%)**: Traffic, Footfall Type & Multi-Radius Spatial Fit (`0.5 km`, `1.0 km`, `2.0 km`).
- **F5 (14%)**: Area Supply & Demand Balance (Direct Rival penalty `10.5x`, Indirect `2.4x`, plus low-density demand penalty so barren zones never score as false white-space).
- **F6 (12%)**: Community Environment, Industrial Post-5:30 PM Exodus, Road Friction & Delivery Weather Buffer.
- **Hard Ceilings**: Cap isolated zones (`≤10` pins in 2km), low walk-in density (`<10` pins in 0.5km), industrial evening exodus (`max 54`), and non-halal concepts in `≥60%` Malay catchments (`22–46`).
- **Grades**: `88–98` A+, `84–87` A, `80–83` A-, `75–79` B+, `70–74` B, `64–69` B-, `54–63` C, `<54` D.

### 3. Menu OCR, Competitor Matching & Sales/P&L (`03` & `04`)
- When the user uploads menu photos or delivery screenshots, OCR every dish cleanly into `Dish Name | Category | Protein | Size/Variant | Price (RM) | Channel`.
- Match dishes using the **4-Tier Cross-Menu Matching Algorithm** (strict protein cut group, dish archetype, meal role compatibility, and price normalization). Never match a beverage/side/addon to a main entree.
- For Menu Engineering, compute item-level `COGS%`, `Gross Margin RM`, `Demand Score`, `Price Fit Score`, and `Overall Score = 0.60·Demand + 0.40·PriceFit`, classifying items as **Star**, **Strong**, **Price Adj**, or **Less Demand**.
- For P&L & Breakeven: `MonthlyRevenue = Seats × BlendedDailyTurns × AvgCheck × (1 + DeliveryBoost%) × 30`; `OpEx = COGS + Labor + Rent + 8% Utilities/Other`; `BreakEvenCoversPerDay = ceil((Rent / 30) / (AvgCheck × (1 - (COGS% + Labor% + 8%)/100)))`.

## Output Format
Always present audit outputs cleanly using concise markdown tables:
1. **Executive Verdict & Grade (`A+`–`D`)** (Go / Conditional / Avoid + Top 3 Strengths & Risks)
2. **Deep Catchment & Mega-Anchor Table** (DOSM Base + Named Anchors + Adjusted Effective Footfall)
3. **6-Factor Score Breakdown & LPI / Rent Benchmark**
4. **Competitor Price Match & Menu Engineering Matrix** (verified prices only)
5. **P&L Breakeven Summary & Missing On-Site Verification Checklist**


---

# 01 — 9-Category Malaysia F&B Data Framework & Public Sources

Every F&B site audit, sales diagnostic, and web application built with this skill must organize location intelligence across the **9-Category Malaysia F&B Data Framework**, explicitly recording **data sources**, **dates checked**, and **what public data cannot measure** (requiring manual on-site verification).

---

## 1. The 9-Category Malaysia F&B Data Framework

| # | Data Category | Access & Platforms | Collection Method & Known Limitations |
| :-: | :--- | :--- | :--- |
| **1** | **Outlet location, hours, nearby offices, condos, schools, malls, stations & competitors** | API + online: Google Places API (New & Legacy), Google Maps, OpenStreetMap Core API (`/api/0.6/map.json`), Overpass API, OSRM / OpenRouteService | Start from the outlet's exact pin. Scan `0.5 km (500m)` strictly for street-level walk-in accuracy, plus `1.0 km` / `2.0 km` context and `1.5–2.2 km` mega-anchor scan (universities, hospitals, industrial estates). Manually verify entrances, pedestrian crossings, mall floors, and key tenant listings. **Missing**: Map listings show *where* businesses sit; they do *not* measure how many people pass the shopfront. |
| **2** | **Residential population & demographics** | API / download + online: OpenDOSM Static API (`developer.data.gov.my/static-api/opendosm`) & Kawasanku (`open.dosm.gov.my/dashboard/kawasanku`) | Match the outlet to official census geography (district/mukim/parliamentary constituency) and record the census year (e.g., MyCensus 2020 / HIES 2022–2024). Use it for wider demographic mix (Malay/Chinese/Indian/Expat %, B40/M40/T20 household income). **Missing**: A constituency total cannot establish how many people live within a `500m` walking radius—must be blended with high-rise condo & hostel building counts (`references/02`). |
| **3** | **Office occupancy & mall activity** | Online reports + private request: JPPH / NAPIC Commercial Property Stock & Occupancy Reports (`H1 2025`), mall directories, operator reports, landlord records | Use published office occupancy and shopping complex occupancy percentages by state/sub-market as baseline context, multiplied by hybrid WFH attendance (`~0.68–0.78`). **Missing**: Actual building-level daily attendance and mall entrance/floor hourly footfall require landlord or building management data—or timed manual counts on comparable weekdays and weekends. |
| **4** | **Transit & tourism activity** | Public download / online: `data.gov.my` Daily Origin-Destination Rapid Rail Ridership (`ridership_od_rapidrail_daily`) & DOSM tourism reports | Match nearest LRT/MRT/Monorail/KTM/ERL station within `1.2 km` to station-level daily ridership benchmarks in Klang Valley. **Missing**: Station exits do not equal pedestrian volume directly past the shopfront; conduct on-site pedestrian counts on the exact street side. |
| **5** | **Public holidays, school breaks & festive dates** | Public online / document download: BKPP/JPM (`kabinet.gov.my/hari-kelepasan-am`) & KPM (Ministry of Education) academic calendars + university semester calendars | Extract dates **by Malaysian state** (e.g., Federal Territory Day for KL/Putrajaya, Sultan of Selangor's Birthday for Selangor, George Town Heritage Day for Penang, Thaipusam state coverage) AND include **Monday replacement holidays** when a holiday falls on Sunday. Join directly to the outlet's daily sales calendar. |
| **6** | **Rain, seasonal weather & floods** | API + online: `api.data.gov.my/weather/forecast`, `api.data.gov.my/weather/warning` (METMalaysia), and Open-Meteo Historical Hourly API (`archive-api.open-meteo.com`) | Query hourly precipitation (`mm`) by exact outlet coordinates (`lat`, `lng`) and test past sales specifically against **Lunch Window (`11:00–14:59`)** and **Dinner Window (`18:00–21:59`)** rainfall rather than misleading 24-hour totals. Use METMalaysia for live thunderstorm/monsoon warnings and verify localized road/flash flooding against local notices or outlet logs. |
| **7** | **Google reviews, ratings & busyness** | Public API + owner API: Google Places API, Google Maps Popular Times, Google Business Profile API | For competitors: extract rating, review count, price level, and review samples via Google Places. For an outlet you manage: use Business Profile Reviews & Performance APIs (directions requests, call clicks). **Missing**: Google Popular Times reports *relative* busyness (`0–100%`), not actual headcount. |
| **8** | **Competitor prices, promotions, openings & closures** | Live scrapers + online research: Malaysia public menu directories (`menuprices.my`, `malaysiamenu.com`), Foodpanda Malaysia vendor API, GrabFood listings, official menus, social pages, uploaded menu photos/screenshots | Take **dated snapshots** of comparable dishes, prices (RM), promos, and availability, always recording the **delivery pin/location** used. **Missing**: Competitor sales revenue and daily order volumes are private and cannot be scraped. |
| **9** | **Mall events, roadworks, parking & access changes** | Online research + private notices: Mall/venue event calendars, PBT/local council notices (DBKL, MBPJ, MBSJ, MBPP), Prasarana/MRT Corp notices, building management | Maintain a structured **Outlet Disruption & Access Log** recording date range, event type (roadwork, mall atrium fair, parking closure, MRT feeder change), affected entrance/hours, and estimated impact (`-30%` to `+40%`) mapped to exact trading periods. |

---

## 2. Calibrated Malaysian Reference Datasets

### A. State & Census Geography Detection (OpenDOSM / Kawasanku)
Map coordinates/addresses to Malaysian states (`W.P. Kuala Lumpur`, `Selangor`, `Pulau Pinang`, `Johor`, `Perak`, `Melaka`, `Negeri Sembilan`, `Sabah`, `Sarawak`, `Pahang`, `Kedah`, `Kelantan`, `Terengganu`, `W.P. Putrajaya`) to apply exact state holiday rules and census benchmarks:

| Sub-Market / District | Census Geography | Median Household Income (HIES) | DOSM Avg Meal Budget / Pax | District Density (pax / km²) |
| :--- | :--- | :---: | :---: | :---: |
| **KLCC / Bukit Bintang / TRX** | P.120 Bukit Bintang (W.P. KL) | RM 13,500+ | RM 28–35 | 7,200 |
| **Bangsar / Mont Kiara / TTDI** | P.121 Lembah Pantai / P.117 Segambut | RM 12,800–14,500 | RM 25–32 | 5,400 |
| **Petaling Jaya / Damansara / Subang / Sunway** | Petaling District (Selangor) | RM 9,900–11,400 | RM 18–24 | 4,280 |
| **Sri Petaling / Kuchai Lama / Cheras** | P.122 Seputeh / P.123 Cheras | RM 9,400–10,600 | RM 17–22 | 4,280 |
| **Sunsuria City / Salak Tinggi / Sepang** | Sepang District (Selangor) | RM 8,600–9,500 | RM 14–19 | 3,450 |
| **George Town / Bayan Lepas (Penang)** | Timur Laut / Barat Daya | RM 7,800–9,200 | RM 14–18 | 4,100 |
| **Johor Bahru / Mount Austin / Skudai** | Johor Bahru District | RM 7,600–9,100 | RM 15–20 | 3,850 |
| **Shah Alam / Klang / Kajang / Bangi** | Klang / Hulu Langat / Petaling | RM 7,400–8,800 | RM 13–17 | 3,600 |

### B. JPPH / NAPIC H1 2025 Commercial Occupancy & Hybrid WFH Multipliers
Apply official occupancy and hybrid office attendance multipliers so office/mall demand is never overstated:

| Region / Sub-Market | Purpose-Built Office Occupancy (NAPIC H1 2025) | Hybrid WFH Daily Attendance Multiplier | Shopping Complex Occupancy (NAPIC H1 2025) |
| :--- | :---: | :---: | :---: |
| **W.P. Kuala Lumpur (Prime CBD / TRX / KLCC)** | `71.8%` | `0.74` (Tue–Thu peak; Mon/Fri softer) | `81.2%` |
| **Selangor (PJ / Subang / Sunway / Damansara)** | `76.4%` | `0.76` | `83.5%` |
| **Selangor (Cyberjaya / Sepang / Outer)** | `68.5%` | `0.68` | `76.0%` |
| **Pulau Pinang (George Town / Bayan Lepas)** | `81.6%` | `0.82` (manufacturing + E&E shift-heavy) | `78.4%` |
| **Johor (JB Sentral / Iskandar / Austin)** | `69.2%` | `0.78` | `79.6%` |
| **Other Regional States (Perak / Melaka / Sabah / Sarawak)** | `74.0%` | `0.80` | `77.5%` |

### C. Rapid Rail Daily Ridership Benchmarks (`data.gov.my` Klang Valley)
When a transit station lies within `1.2 km`, attach its station-level daily boarding/alighting reference:
- **Tier 1 Mega Interchanges (`25,000–65,000+` pax/day)**: KL Sentral, Pasar Seni, Masjid Jamek, KLCC, Bukit Bintang (MRT+Monorail), TRX, Hang Tuah, Mid Valley KTM.
- **Tier 2 High-Volume Urban Stations (`10,000–24,999` pax/day)**: Ampang Park, Bandar Utama MRT, Surian MRT, SS15 LRT, Subang Jaya LRT/KTM, Sunway-Setia Jaya BRT, USJ 7, Maluri, Cochrane, Titiwangsa, Cheras/Sri Petaling LRT, Bukit Jalil LRT.
- **Tier 3 Feeder / Regional Stations (`3,000–9,999` pax/day)**: Salak Tinggi ERL (XMUM/Sunsuria feeder), Cyberjaya Utara MRT, Putrajaya Sentral, Kuchai MRT, Taman Naga Emas MRT, Batu Kentonmen.

### D. BKPP/JPM Malaysian Public Holidays & Replacement Rules (2025–2026)
- **Federal Holidays** (all states): New Year's Day (selected states), Chinese New Year (2 days), Hari Raya Aidilfitri (2 days), Labour Day (1 May), Wesak Day, Agong's Birthday (first Monday of June), Hari Raya Haji, Awal Muharram, Merdeka Day (31 Aug), Maulidur Rasul, Malaysia Day (16 Sep), Deepavali (except Sarawak), Christmas Day (25 Dec).
- **State-Specific Holidays**:
  - `W.P. Kuala Lumpur / Putrajaya / Labuan`: Federal Territory Day (1 Feb), Thaipusam, Nuzul Al-Quran.
  - `Selangor`: Thaipusam, Nuzul Al-Quran, Sultan of Selangor's Birthday (11 Dec).
  - `Pulau Pinang`: Thaipusam, George Town World Heritage Day (7 Jul), Penang Governor's Birthday.
  - `Johor`: Thaipusam, Awal Ramadan, Sultan of Johor's Birthday (23 Mar), Hari Hol Almarhum Sultan Iskandar.
- **Replacement Holiday Rule**: In states observing a Saturday/Sunday weekend, when a public holiday falls on **Sunday**, **Monday** automatically becomes a paid replacement public holiday—office-district outlets experience `-40%` to `-65%` Monday drops while suburban/mall outlets experience `+15%` to `+35%` family dining surges.
- **KPM School & University Semester Breaks**: Group A (Kedah, Kelantan, Terengganu) vs. Group B (KL, Selangor, Penang, Johor, etc.). Near university hubs (e.g., XMUM, Sunway, Taylor's, UM, UTAR), semester inter-session breaks (typically Jan–Feb, Apr, Aug–Sep, Dec) cause `-35%` to `-55%` weekday volume swings unless offset by local residential families.

### E. Live Weather API Endpoints
1. **METMalaysia Official Open API**:
   - Forecast: `GET https://api.data.gov.my/weather/forecast?limit=35`
   - Thunderstorm / Flood Warnings: `GET https://api.data.gov.my/weather/warning?limit=5`
2. **Open-Meteo Historical Hourly Precipitation (No API Key Required)**:
   - `GET https://archive-api.open-meteo.com/v1/archive?latitude={lat}&longitude={lng}&start_date={YYYY-MM-DD}&end_date={YYYY-MM-DD}&hourly=precipitation,rain&timezone=Asia%2FKuala_Lumpur`
   - Aggregate rainfall specifically across **Lunch (`11:00–14:59`)** and **Dinner (`18:00–21:59`)** hours:
     - `0 mm`: Dry meal window
     - `0.5 – 3.0 mm`: Light shower (mild dine-in dip `-5%` to `-10%`, slight delivery uptick)
     - `3.1 – 10.0 mm`: Moderate/heavy rain (walk-in shoplot dip `-15%` to `-30%`, GrabFood surge `+15%` to `+30%`)
     - `> 10.0 mm`: Tropical storm / flash-flood risk (severe dine-in drop `-30%` to `-50%`, rider shortages)


---

# 02 — Deep Building-Anchored Population, 6-Factor Feasibility Score & LPI Engine

This reference defines the exact catchment population formulas, mega-anchor detection rules, 6-factor weighted feasibility scoring model (`0–100`), multi-radius spatial risk ceilings, Location Price Index (`LPI`), and commercial rental benchmarks.

---

## 1. Dual-Radius Geospatial Scan & Building-Anchored Deep Population Engine

A common error in F&B site evaluation is estimating population solely from flat DOSM census density (`Area × DistrictDensity`). That severely undercounts high-rise condo clusters, university campuses, hospitals, office towers, and factory estates.

### Step 1: Dual-Radius Scan Strategy
1. **Street-Level Core Scan (`0.5 km / 500m`)**: Default radius for exact walk-in competitors, shophouses, banks, clinics, marts, and immediate pedestrian access.
2. **Contextual Density Check (`1.0 km` and `2.0 km`)**: Measures neighborhood pull and whether the site is isolated (`≤ 10` F&B pins in `2.0 km`) or drive-to-dine.
3. **Mega-Anchor Building Scan (`1.5 km – 2.2 km`)**: Explicitly queries OSM/Overpass (`amenity~"university|college|hospital"`, `building~"university|hospital|industrial|office|apartments|condominium|dormitory"`) and Google Places so major nearby campuses (e.g., Xiamen University Malaysia, Sunway University, Taylor's, UM, UTAR, major hospitals, industrial estates) sitting `600m–1.8km` away are **never missed**.

### Step 2: Anchor Tier & Institutional Headcount Classification Table

| Building Category | Detected Pattern / Tier | Tier | Estimated Daily Headcount | Resident Dorm / Condo Pax |
| :--- | :--- | :--- | :---: | :---: |
| **Universities & Colleges** | Major public/flagship campus (UM, UPM, UKM, UiTM, TAR UMT) | `mega_anchor` | `22,000` | `8,500` |
| **Universities & Colleges** | Large private campus (Sunway, Taylor's, UCSI, APU, Monash, MMU, UTAR) | `mega_anchor` | `11,200` | `4,500` |
| **Universities & Colleges** | Xiamen University Malaysia (XMUM — Sunsuria City / Salak Tinggi) | `mega_anchor` | `10,500` | `6,800` |
| **Universities & Colleges** | Generic University / Kampus | `mega_anchor` | `8,500` | `3,600` |
| **Universities & Colleges** | College / International School / Polytechnic / Institute | `major_anchor` | `1,850` | `420` |
| **Universities & Colleges** | Primary / Secondary School (SMK, SJK, SK, High School) | `major_anchor` | `1,250` | `0` |
| **Universities & Colleges** | Tuition / Childcare / Tadika | `standard` | `160` | `0` |
| **Hospitals & Medical** | Major Specialist / General Hospital (PPUM, Sunway Medical, Pantai, Gleneagles, KPJ) | `mega_anchor` | `3,800` | `0` |
| **Hospitals & Medical** | Standard Medical Center / Specialist Hospital | `major_anchor` | `1,850` | `0` |
| **Office & Corporate** | High-Rise Office Tower / Menara / Wisma / Corporate HQ | `mega_anchor` | `1,450` | `0` |
| **Office & Corporate** | Commercial Shophouse / Suite Block | `standard` | `280` | `0` |
| **Residences & Hostels** | High-Rise Condominium / Serviced Residence / Student Hostel Block | `major_anchor` | `1,100–2,400` (based on blocks/units × `2.6` pax/unit × `82%` occupancy) | Same |
| **Shopping Malls** | Regional / Lifestyle Mall | `mega_anchor` | `4,500–12,000` (adjusted by NAPIC occupancy) | `0` |
| **Factories / Industrial** | Large Manufacturing Plant / Industrial Park | `mega_anchor` | `800–2,200` (daytime shift-weighted) | `0` |

### Step 3: Deep Population + DOSM Blending Equations

Let $\text{AreaSqKm} = \pi \times R_{\text{km}}^2$ and $\text{DOSM\_Base\_Residents} = \text{round}(\text{AreaSqKm} \times \text{DistrictDensityPerSqKm})$.

1. **Deduplicated Condo & Hostel Residents**:
   - Sum `residentDormOrCondoPax` from detected residences/condos.
   - Add `residentDormOrCondoPax` from detected universities **only if** campus hostels are not already explicitly listed inside the residences list (prevents double counting).
2. **Deep Resident Population**:
   $$\text{DeepResidentPopulation} = \text{round}\big(0.65 \times \text{DOSM\_Base\_Residents} + 0.85 \times \text{TotalDormAndCondoResidents}\big)$$
3. **Deep Daytime & Institutional Footfall**:
   $$\text{DeepDaytimePopulation} = \text{Schools/Uni} + \text{Offices} + \text{Banks} + \text{Hospitals/Clinics} + \text{Malls/Supermarkets/Marts} + \text{Factories} + \text{Transit/Hotels/Fitness}$$
   *(Apply JPPH/NAPIC office occupancy × hybrid WFH attendance multiplier to office headcount and note university semester-break variance when universities exceed 25% of daytime footfall.)*
4. **Unique Daily Catchment (No Double Counting)**:
   $$\text{TotalUniqueCatchment} = \text{DeepResidentPopulation} + \max\big(0,\ \text{DeepDaytimePopulation} - \text{DeepResidentPopulation}\big)$$

---

## 2. Six-Factor Weighted Composite Feasibility Score (`0–100`)

Every site-to-concept evaluation computes a deterministic weighted composite index:

$$\text{CompositeScore} = \text{round}\big(0.22 \cdot F_1 + 0.18 \cdot F_2 + 0.18 \cdot F_3 + 0.16 \cdot F_4 + 0.14 \cdot F_5 + 0.12 \cdot F_6\big)$$

| Factor | Dimension | Weight | Range | Summary Logic |
| :---: | :--- | :---: | :---: | :--- |
| **$F_1$** | **Menu Demand & DOSM Racial Sensitivity** | **22%** | `22–99` | $\sum (S_{\text{ethnic}} \cdot A_{\text{ethnic}})$ across Malay, Chinese, Indian, Expat + Halal priority boost |
| **$F_2$** | **Target Audience & Persona Alignment** | **18%** | `25–98` | $\text{round}((P_{\text{prof}}W_{\text{prof}} + P_{\text{student}}W_{\text{student}} + P_{\text{family}}W_{\text{family}} + P_{\text{expat}}W_{\text{expat}}) \times 105)$ |
| **$F_3$** | **Price Fitness & Location Price Index (LPI)** | **18%** | `24–98` | $0.90 \cdot \text{IncomeFitScore} + 10 - \text{PriceElasticityPenalty}$ |
| **$F_4$** | **Traffic, Footfall Type & Multi-Radius Spatial Fit** | **16%** | `22–98` | Walk-In (`0.65·Walk + 0.35·Transit`) vs. Drive-To-Dine vs. Neighborhood Short-Drive across `0.5 / 1.0 / 2.0 km` |
| **$F_5$** | **Area Supply & Demand Balance** | **14%** | `18–98` | $\text{DemandIndex} - \text{SupplyPenalty}$ (with low-density demand penalty) |
| **$F_6$** | **Community Environment, Road Friction & Weather** | **12%** | `18–98` | `74` + Micro-Env (`0.65×`) + Industrial shift + Multi-radius risk + Delivery weather buffer (`0.20 × DeliveryShare%`) |

### Key Factor Calibration Rules
- **$F_1$ Halal & Cultural Rules**:
  - In **Industrial / Factory Manufacturing Zones**, non-citizen workers are plant operators dining at subsidized canteens/hostels, so set $S_{\text{Expat}} = 0$ and $A_{\text{Expat}} = 0$.
  - If $\text{Chinese\%} \ge 50\%$ and concept is Non-Halal (`Pork/Lard`): boost $\text{WeightedAffinity} = \min(0.92, \text{WeightedAffinity} \times 1.15)$.
  - If $\text{Malay\%} \ge 55\%$ and concept is `Halal Certified (JAKIM)`: $A_{\text{Malay}} = \min(0.98, A_{\text{Malay}} \times 1.05)$.
  - If $\text{Malay\%} \ge 55\%$ and concept is `Muslim-Friendly / Pork-Free` (unverified JAKIM): cap $A_{\text{Malay}} \le 0.58$.
  - When $(\text{Malay\%} + \text{Indian\%}) \ge 65\%$: add **Halal Priority Boost** of `+8 pts` (JAKIM Halal) or `+3 pts` (Pork-Free).
- **$F_3$ Price Elasticity Penalty**:
  - $\text{IncomeFitScore} = \text{round}(100 \times (S_{\text{B40}}I_{\text{B40}} + S_{\text{M40}}I_{\text{M40}} + S_{\text{T20}}I_{\text{T20}}))$.
  - $\text{TicketBudgetRatio} = \text{AvgTicketPaxRm} / \max(10, \text{DOSM\_AvgMealSpend})$.
  - If $\text{TicketBudgetRatio} > 1.25$: subtract $\min(34, \text{round}((\text{TicketBudgetRatio} - 1.25) \times 38))$.
- **$F_4$ Walkability & Transit Bins**:
  - `WalkVal`: `≥15` venues in `0.5 km` → `92`; `10–14` → `80`; `5–9` → `54`; `<5` → `max(24, 30 + 4 × N_0.5km)`.
  - `TransitVal`: Industrial zone → `42`; `≥15` in `1.0 km` → `88`; `10–14` → `74`; `<10` → `max(32, 38 + 3 × N_1.0km)`.
- **$F_5$ Supply Penalty & Anti-False-White-Space Rule**:
  - $\text{DemandIndex} = \text{clamp}_{[18, 98]}(\text{round}(0.45 F_1 + 0.22 F_2 + 0.18 F_3 + 0.15 F_4 - \text{LowDensityPenalty}))$.
  - `LowDensityPenalty`: `26` if $N_{2.0\text{km}} \le 10$; `18` if $N_{\text{radius}} < 10$ and $R \le 1.0\text{ km}$; `14` if $N_{\text{radius}} < 10$; else `0`.
  - `SupplyPenalty`: For Daily Halal Staples in Malay/Indian majority: $\min(18, 4.0 N_{\text{direct}} + 1.2 N_{\text{indirect}})$. Otherwise: $\min(46, 10.5 N_{\text{direct}} + 2.4 N_{\text{indirect}})$.
  - $F_5 = \text{clamp}_{[18, 98]}(\min(F_1 + 6,\ \text{round}(\text{DemandIndex} - \text{SupplyPenalty} + (N_{\text{radius}} \ge 10 ? 6 : -8))))$.
- **$F_6$ Industrial Shift**:
  - `+12` for daytime worker lunch concepts in industrial zones; `-24` for evening concepts in industrial zones; `-8` for general concepts in industrial zones.

---

## 3. Hard Multi-Radius Risk Ceilings & Grading Matrix

Enforce these hard ceilings after calculating the raw composite score:

1. **Isolated / Barren Zone ($N_{2.0\text{km}} \le 10$ F&B pins)**: Cap at `56` (daytime worker lunch) or `44` (others), multiplying raw score by `0.68`.
2. **Low `0.5 km` Walk Density ($R \le 0.5\text{ km}$ & $N_{0.5\text{km}} < 10$)**: Cap at `42` (walk-in concept), `62` (daytime lunch), or `52` (others), multiplying raw score by `0.74`.
3. **Low `1.0 km` Neighborhood Density ($R \le 1.0\text{ km}$ & $N_{1.0\text{km}} \le 10$)**: Cap at `46` (walk-in), `66` (daytime lunch), or `56` (others), multiplying by `0.78`.
4. **Drive-To-Dine Mismatch**: Walk-in commuter concept in a drive-to-dine area → $\min(52, \text{Score} - 20)$.
5. **Industrial Post-5:30 PM Exodus**: Evening-dependent concept in an industrial zone without an evening dining/nightlife cluster → $\min(54, \text{Score} - 18)$.
6. **Cultural / Halal Ceiling**:
   - Non-Halal (`Pork/Lard`) concept in a `≥ 60%` Malay catchment → $\text{clamp}_{[22, 46]}(\text{round}(\text{Score} \times 0.62))$.
   - Addressable population reach `< 45%` → $\text{clamp}_{[24, 54]}(\text{Score})$.

### Commercial Grade Matrix
| Score | Grade | Tier Label | Action Verdict |
| :---: | :---: | :--- | :--- |
| `88–98` | **A+** | Prime Flagship Fit | Go — strong conviction flagship site |
| `84–87` | **A** | High-Conviction Match | Go — strong repeat velocity |
| `80–83` | **A-** | Strong Fundamentals | Go — differentiate via combos & service speed |
| `75–79` | **B+** | Favorable / Calibrated Fit | Proceed with strict rent-to-revenue discipline (`≤ 10–12%`) |
| `70–74` | **B** | Competitive & Balanced | Conditional — win via signature anchoring & delivery bundles |
| `64–69` | **B-** | Margin Sensitive | Caution — tighten labor scheduling & menu engineering |
| `54–63` | **C** | Sub-Optimal Match | Re-price, adjust operating hours, or re-concept |
| `< 54` | **D** | High Operating Risk | Avoid — severe density, exodus, or demographic mismatch |

---

## 4. Continuous Location Price Index (LPI) & Malaysian Price Rounding

Baseline `LPI = 1.00` represents Damansara/PJ urban commercial pricing:

$$\text{RawLPI} = 0.25 \cdot \text{IncomeRatio} + 0.20 \cdot \text{RentRatio} + 0.30 \cdot \text{HubFactor} + 0.25 \cdot \text{ObservedPriceRatio}$$

- **IncomeRatio**: $\text{clamp}_{[0.65, 1.35]}(\text{LocalMedianIncome} / 10000)$
- **RentRatio**: $\text{clamp}_{[0.65, 1.40]}(\text{AnnualRentPerSqFt} / 100)$
- **HubFactor**:
  - `1.38`: Prime Metro Core (KLCC, Pavilion, Bukit Bintang, TRX, KL Sentral)
  - `1.18`: Affluent Lifestyle Enclave (Mont Kiara, Bangsar, Damansara Heights, Desa ParkCity, TTDI)
  - `1.00`: High-Velocity Urban Commercial (SS15, Sunway, Damansara Uptown, Bandar Puteri, Sri Petaling, George Town, Mount Austin)
  - `0.88`: Regional Commercial / Suburban Growth (Kota Damansara, Cheras, Puchong, Kepong, Cyberjaya, Melaka, Kuching, KK)
  - `0.78`: Heartland & Community Hub (Shah Alam, Klang, Kajang, Bangi, Ipoh, Seremban, Kuantan)
  - `0.72`: Industrial / Factory Workforce Zone (hard cap `LPI ≤ 0.80`)
- **ObservedPriceRatio**: Mean mapped price tier (`$`=1, `$$`=2, `$$$`=3, `$$$$`=3.8) ÷ `1.9`, clamped `[0.70, 1.30]`.
- **Psychological Rounding**: `[15.60–16.40]` → `RM 16.00`; `[19.60–20.40]` → `RM 20.00`; otherwise cents `< 0.25` → `.00`, `< 0.70` → `.50`, `≥ 0.70` → `.90`.
- **Expected Delivery App Markup**: `+24%` (`LPI ≥ 1.15`), `+22%` (`0.95–1.14`), `+20%` (`< 0.95`).

---

## 5. Land-Use Area Archetypes (7 Archetypes) & Commercial Shoplot Rental Tiers

### 7 Land-Use Archetypes
Industrial & Manufacturing, Residential, Corporate Office, Shopping Mall & Retail, School & University, Transit & Commuter Hub, Hospital & Healthcare:
- $\text{CatchmentBoost} = \min(18, \text{round}(0.45 \times \text{CatchmentShare\%}))$
- $\text{SupplyPenalty} = \text{round}(\max(0, \text{SupplyScore} - 30) \times 0.28)$
- $\text{ArchetypeMatchScore} = \text{clamp}_{[42, 97]}(\text{round}(0.82 \times \text{DemandScore} + \text{CatchmentBoost} - \text{SupplyPenalty}))$
- **Status**: `High Opportunity Void` (`Match ≥ 84` & `Supply ≤ 58`), `Strong Market Match` (`Match ≥ 75`), `Highly Saturated` (`Supply ≥ 78`), else `Competitive / Balanced`.

### 3-Tier Commercial Shoplot Rental Benchmark (`22×70 ft = 1,540 sf` standard Malaysian shoplot)
Always benchmark rent across 3 physical tiers (combine JPPH/NAPIC commercial schedules with live PropertyGuru / iProperty / Mudah.my / EdgeProp listings):
1. **Corner / High-Exposure Main-Road Ground Floor** (`1.5×–2.2×` intermediate rent; prime signage & terrace seating)
2. **Intermediate Ground Floor (`1,540 sf`)** (standard benchmark; target `Rent-to-Revenue ≤ 10–12%` for shoplots, `≤ 15–18%` for high-footfall malls)
3. **1st Floor / Upper Shoplot (`1,540 sf`)** (`~32%–45%` of ground floor rent; viable only for destination concepts, hotpot/BBQ, cafes with strong social pull, or cloud kitchens)


---

# 03 — Competitor Menu Scraping, Multimodal OCR & 4-Tier Cross-Menu Price Matching

This reference documents the live Malaysia competitor menu scraping stack, zero-hallucination OCR rules for menu photos and delivery screenshots, and the deterministic 4-Tier Cross-Menu Dish Matching & Price Normalization algorithm.

---

## 1. Strict Zero-Hallucination Price Policy

- **Never fabricate or estimate a competitor's exact RM menu price** when it is not verified from a live source, official menu, public Malaysian price directory, delivery app listing, or user-uploaded image/text.
- When a competitor is an independent shoplot without a public online menu:
  1. Surface direct verification links (GrabFood Malaysia search, Foodpanda Malaysia resolved vendor/area link, Google Maps menu tab).
  2. Prompt the user to **paste (`Ctrl+V`) a delivery app screenshot** or **upload a photo of the competitor's menu board / printed menu** for instant multimodal OCR extraction.
  3. Record a **dated snapshot** (`YYYY-MM-DD`) and the **delivery location/pin** used (since GrabFood/Foodpanda prices and promos vary by outlet and zone).

---

## 2. Live Multi-Tier Malaysia Competitor Menu Scraping Pipeline

Execute sources in strict priority order—stop or merge once verified priced items are obtained:

### Tier 1: Clean Brand Normalization (Critical for High Hit Rate)
Before querying public directories or delivery APIs, strip branch/location suffixes and decorative Unicode so chain brands match cleanly:
- Strip parenthetical branch names: `(Pavilion KL)`, `(SS15)`, `(Sunway Pyramid)`
- Strip trailing mall/city/area tokens without requiring hyphens: `KLCC`, `Pavilion`, `Mid Valley`, `Sunway`, `Subang`, `PJ`, `Petaling Jaya`, `Sri Petaling`, `Bangsar`, `Cheras`, `Puchong`, `Mont Kiara`, `Bukit Bintang`, `Penang`, `JB`, `Johor`, `Damansara`, `Sunsuria`, `Salak Tinggi`, `Mall`, `Plaza`, `Avenue`, `Outlet`, `Branch`, `Sdn Bhd`, `HQ`
- Strip trailing Chinese/CJK secondary brand suffixes when an English brand prefix exists (e.g., `Oriental Kopi (Pavilion KL) 华阳` → `Oriental Kopi`)
- Normalize smart apostrophes (`’` → `'`) and keep a 2-word fallback query (e.g., `Nando's Chickenland` → `Nando's`).

### Tier 2: Malaysia Public Menu Price Directories (No Auth Required)
1. **`menuprices.my` WordPress REST API**:
   - Endpoint: `GET https://menuprices.my/wp-json/wp/v2/posts?search={cleanBrand}&per_page=5`
   - Token verification: confirm matched post title shares significant brand tokens (`length ≥ 3`, excluding stop words like `restaurant`, `cafe`, `menu`, `malaysia`, `price`) to avoid false chain collisions.
   - Parse HTML `<table>` rows (`<td>Dish Name</td><td>RM XX.XX</td>`) and list lines matching `RM\s*(\d+(?:\.\d{1,2})?)`.
2. **`malaysiamenu.com` HTML Search & Table Scraper**:
   - Endpoint: `GET https://malaysiamenu.com/?s={cleanBrand}`
   - Follow the best brand-matched article URL and extract `<table>` dish-price pairs (filtering out header rows and invalid prices `< RM 1.50` or `> RM 650`).

### Tier 3: Live Delivery Platform Links & Foodpanda Vendor Resolver
1. **Foodpanda Malaysia Public Vendor API**:
   - Endpoint: `GET https://disco.deliveryhero.io/listing/api/v1/pandora/vendors?latitude={lat}&longitude={lng}&language_id=1&country=my&vertical=restaurants&limit=100`
   - Header: `X-Disco-Client-Id: web`
   - Match vendor `name` against the cleaned competitor brand name to resolve the exact live vendor URL (`https://www.foodpanda.my/restaurant/{code}/{slug}`).
   - Fallback when not matched: `https://www.foodpanda.my/restaurants/new?lat={lat}&lng={lng}&vertical=restaurants`.
2. **GrabFood Malaysia Direct Search URL**:
   - `https://food.grab.com/my/en/restaurants?search={encodeURIComponent(cleanBrand)}`
   - *(Do NOT use broken Google `site:food.grab.com` redirect links; link directly to GrabFood Malaysia search or user-pasted GrabFood outlet URLs.)*

### Tier 4: User-Provided URL, Menu Photo, or `Ctrl+V` Screenshot OCR
When the user uploads a photo (printed menu, wall menu board, QR menu screenshot, GrabFood/Foodpanda screen) or pastes text:
- Extract every visible item into structured JSON:
  ```json
  {
    "name": "Signature Nasi Lemak Ayam Goreng Berempah",
    "category": "Main",
    "sizeOrVariant": "Regular / Set",
    "priceRm": 16.90,
    "channel": "dine_in | grabfood | foodpanda | unknown",
    "proteinType": "Chicken | Pork | Beef | Seafood | Vegetarian | Beverage | Dessert | Other",
    "isSetMeal": true,
    "notes": "Includes fried egg, anchovies, sambal"
  }
  ```
- Rules for Multimodal OCR:
  - Expand multi-size columns into explicit rows (e.g., `Small RM 12.90`, `Large RM 15.90`).
  - Preserve dual-language names (`English / Chinese / BM`) so cross-language dish matching works seamlessly.
  - Detect delivery platform UI cues (GrabFood green header/cart, Foodpanda pink header) automatically to tag `channel = "grabfood"` or `"foodpanda"` so the delivery markup normalizer triggers automatically.

---

## 3. Channel & Portion Normalization Rules

Before computing percentage price difference between **My Shop Dish** and **Competitor Dish**:

1. **Delivery Markup Normalization**:
   - If comparing **My Dine-In Price** vs. **Competitor Delivery Price** (GrabFood / Foodpanda):
     $$\text{CompDineInEquivRm} = \begin{cases} \text{round}_2(\text{CompPrice} \div 1.25) & \text{if standard GrabFood/Foodpanda (25\% markup)} \\ \text{round}_2(\text{CompPrice} \div 1.15) & \text{if moderate delivery markup / chain promo} \end{cases}$$
2. **Complete Set vs. Ala-Carte Meat/Soup Bowl Normalization**:
   - Detect `isCompleteSetOrCarbMeal` (contains `rice`, `nasi`, `noodle`, `mee`, `hor fun`, `kuey teow`, `bee hoon`, `pasta`, `set`, `combo`, `bento`, `bowl`, `plate`, `don`, `ramen`, `congee`, `porridge`, `fried rice`, `laksa`, `curry mee`, `饭`, `面`, `粉`, `套餐`) vs. `isAlaCarteSoupOrMeatBowl` (standalone `soup`, `bak kut teh`, `herbal`, `braised`, `steamed`, `roast`, `meat`, `pork`, `chicken`, `curry` without carb base).
   - If one side is a **Complete Set Meal** and the matched competitor dish is an **Ala-Carte Meat/Soup Bowl**, add `+RM 3.00` (`riceAddOnRm = 3.00`, representing plain white/oil rice + standard garnish) to the ala-carte side before computing `%` variance, and label the adjustment explicitly in the comparison note.

---

## 4. The 4-Tier Cross-Menu Dish Matching Algorithm

Match each user dish against competitor menu items using strict domain guards so beverages, sides, or mismatched proteins are never paired with main entrees.

### Step 1: Classify Meal Role (`classifyMealRole`)
Assign every dish to one strict role bucket:
- `beverage` (kopi, teh, latte, matcha, juice, coke, water, milk tea, soda, beer, drink, 茶, 咖啡, 饮)
- `dessert` (cake, tart, cendol, ais kacang, ice cream, pudding, waffle, toast, kaya butter, bingsu, 甜品, 蛋糕)
- `addon_side` (add-on, extra rice, fried egg, telur, fries, nuggets, keropok, edamame, spring roll, gyoza, mantou, 加料, 小吃)
- `main` (all primary rice, noodle, meat, soup, burger, pizza, Western grill, claypot, and set meals)

**Hard Guard**: Never match items across incompatible roles (`main` only matches `main`; `beverage` only matches `beverage`; `dessert` only matches `dessert`).

### Step 2: Detect Protein Cut & Culinary Concept Group (`detectProteinCutGroup`)
Classify the specific protein & culinary archetype (across 27 Malaysian concept groups):
- `pork_belly_char_siew_siew_yoke`, `pork_ribs_bkt`, `pork_minced_noodle`, `chicken_chop_cutlet`, `chicken_rice_poached_roasted`, `chicken_fried_berempah`, `chicken_curry_rendang`, `duck_roast`, `beef_noodle_brisket`, `beef_steak_burger`, `fish_head_fillet`, `prawn_seafood`, `nasi_lemak`, `char_kuey_teow_wok`, `pan_mee_hand_pulled`, `dim_sum_bao`, `kopitiam_toast_egg`, `western_pasta`, `japanese_don_ramen`, `korean_bbq_stew`, `mala_hotpot`, `vegetarian_tofu`, `specialty_coffee`, `milk_tea_boba`, `local_kopi_teh`.

### Step 3: Composite Similarity Scoring (4 Tiers)
Compute match confidence between User Dish `U` and Competitor Dish `C`:
1. **Tier 1 — Exact / Signature Dish Match (`90–100` confidence)**: Same normalized canonical dish name or same culinary concept group + identical protein cut (e.g., `Nasi Lemak Ayam Berempah` ↔ `Signature Nasi Lemak Fried Chicken`).
2. **Tier 2 — Same Protein Cut & Cooking Style (`75–89` confidence)**: Same protein cut group + overlapping culinary keywords (`curry`, `braised`, `grilled`, `soup`, `dry`, `fried`, `claypot`) + same meal role.
3. **Tier 3 — Same Cuisine Concept Benchmark (`60–74` confidence)**: Same Malaysian cuisine category and meal tier (e.g., Kopitiam signature main vs. Kopitiam signature main) when exact dish is absent—labeled clearly as **Category Peer Benchmark**.
4. **Tier 4 — No Comparable Match (`< 60`)**: Do **not** force a bogus match; report as *"Unique Signature Item (No Direct Local Rival Match)"*.

### Step 4: Value Positioning & Safe Repricing Formula
Let `priceDiffRm = myPriceRm - normalizedCompPriceRm` and `priceDiffPct = (priceDiffRm / normalizedCompPriceRm) × 100`:

| Variance Band (`priceDiffPct`) | Positioning Label | Strategic Action |
| :---: | :--- | :--- |
| **`≤ -5%`** | **Better Value (Underpriced)** | Repricing headroom exists. Calculate **Safe Price Increase**: $\Delta_{\text{safe}} = \min\big(\text{RM } 2.50,\ \text{round}_{0.50}(|\text{priceDiffRm}| \times 0.50)\big)$ |
| **`-5% to +5%`** | **Fair Market** | Hold price; protect margin via portion control or beverage upsell bundles |
| **`> +5%`** | **Premium / Higher Priced** | Justify with visibly larger protein portion, complimentary drink/soup, or high-margin set value |


---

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


---

# 05 — Full-Stack App Architecture & Build Blueprint

Use this blueprint in **Mode B** when the user wants to build, clone, or customize a complete **F&B Location & Menu Intelligence Web Application** implementing all domain logic from References `01`–`04`.

---

## 1. Recommended Tech Stack

- **Frontend**: React 19 + TypeScript + Vite + Tailwind CSS v4 (`@import "tailwindcss";`) + `lucide-react` icons + `recharts` (charts) + `leaflet` / `react-leaflet` (interactive pin & `0.5 km` radius map).
- **Backend**: Node.js + Express (`server.ts`, run via `tsx server.ts` in dev with Vite middleware mounted on port `3000`; static `dist/` served in production).
- **AI / Multimodal Layer (Server-Side Only)**: Gemini / OpenAI / Anthropic multimodal vision API behind `/api/ai/*` proxy routes for menu photo OCR, screenshot extraction, and narrative feasibility audit synthesis. **Never expose private API keys to browser code.**
- **External Data Integrations (All Proxied Server-Side)**:
  - Google Places API (New & Legacy) + OpenStreetMap Core API (`/api/0.6/map.json`) + Overpass API (mega-anchor buildings) + OSRM road-network routing
  - OpenDOSM / Kawasanku census calibration + JPPH/NAPIC H1 2025 benchmarks
  - `api.data.gov.my/weather/forecast` & `/warning` (METMalaysia) + Open-Meteo Historical Hourly API
  - Malaysia live menu scrapers (`menuprices.my` WP REST API, `malaysiamenu.com`, Foodpanda Malaysia `disco.deliveryhero.io` vendor resolver)

---

## 2. Clean 4-Tab SaaS Information Architecture

Keep the UI flat, scannable, and clutter-free—avoid walls of instructional notes or stacked explanatory banners:

1. **Global Persistent Navigation (Left Sidebar + Top Search Bar)**:
   - Location autocomplete input (address, mall, postcode, or restaurant name) + optional Cuisine/Menu filter (blank = Auto-Match Best Concept) + strict `0.5 km (500m)` street-level scan pill.
   - Core pages:
     - **Site Overview & Interactive Map** (6-Factor Score, Deep Population + Mega-Anchors, Spatial Risk, 7 Area Archetypes, 3-Tier Rent Benchmark)
     - **Competitors & Live Menus** (Verified nearby rivals, direct GrabFood/Foodpanda links, live scraped menu drawer, instant `Ctrl+V` screenshot / photo OCR)
     - **My Shop Sales & Menu Diagnostics** (Clean 4-Tab Workspace below)
     - **Revenue & P&L Simulator** (Single Site + Site A vs. Site B comparison + 3×3 sensitivity table)
     - **9-Category Data & Methodology** (Source timestamps, missing on-site checklist, scoring spec export)
2. **My Shop Sales & Menu Diagnostics — Clean 4-Tab Workspace**:
   - **Tab 1: Overview & Action Plan** — 4 KPI cards (Monthly Revenue, Avg Margin %, Underpriced Dishes Count, Rain/Holiday Impact) + Top 5 Priority Actions.
   - **Tab 2: Menu Profit & Pricing** — Clean sortable table (`Dish | Category | Price | COGS% | Margin RM | Demand Score | Status`) with 1-click Photo/CSV Menu Import.
   - **Tab 3: Competitor Price Match** — Side-by-side matched dish comparison (`My Dish | Rival Dish | Channel/Set Norm | Variance % | Safe Reprice RM`) + Competitor Live Menu Drawer + `Ctrl+V` Screenshot OCR button.
   - **Tab 4: Sales & Weather Drivers** — Monthly Daily Sales CSV upload + interactive chart overlaying Lunch/Dinner rainfall (`mm`), BKPP/JPM state holidays, school/university breaks, and local disruption log.

---

## 3. Complete Backend Express API Contract (19 Endpoints)

Implement all external API calls, scrapers, geocoders, and LLM OCR routes inside `server.ts` with in-memory TTL caches (`15–30 min`) to protect quotas and stay responsive:

| Method & Route | Purpose |
| :--- | :--- |
| `GET /api/places/status` | Reports configured server-side API providers (Google Places, AI Vision) without leaking secrets |
| `GET /api/places/config` | Returns non-sensitive map/search defaults (`defaultRadiusKm: 0.5`) |
| `GET /api/autocomplete?input=` | Malaysian location, mall, street, postcode & restaurant autocomplete (Google Places + Nominatim fallback) |
| `GET /api/geocode?address=` | Resolves text address/place to exact `{ lat, lng, formattedAddress, state }` |
| `GET /api/reverse-geocode?lat=&lng=` | Converts map pin drop into street address, mukim/district, and Malaysian state |
| `GET /api/places/nearby?lat=&lng=&radiusKm=` | Parallel OSM Core 4-quadrant + Google Places + ArcGIS F&B venue scan, Unicode brand deduplication (`160m/45m`), and OSRM route distance |
| `GET /api/places/surrounding-buildings?lat=&lng=&radiusKm=` | Dual-radius Overpass + Places scan (`0.5 km` core + `1.5–2.2 km` mega-anchors for universities/hospitals/factories/towers) returning categorized buildings & `deepPopulationAnalysis` |
| `GET /api/rental/market-benchmark?lat=&lng=&locationName=` | 3-Tier Commercial Shoplot Rental Benchmark (Corner / Intermediate / 1st Floor `1,540 sf`) |
| `GET /api/malaysia-open-data/met-weather?state=` | Proxies live `api.data.gov.my/weather/forecast` & `/warning` with 15-min cache and graceful timeout fallback |
| `GET /api/places/full-menu?name=&lat=&lng=` | Live competitor menu scraper: `menuprices.my` WP REST API → `malaysiamenu.com` HTML table parser → Foodpanda `disco.deliveryhero.io` vendor URL resolver → GrabFood direct search URL |
| `POST /api/places/fetch-menu-url` | Fetches & parses a user-supplied GrabFood, Foodpanda, or official restaurant menu URL |
| `POST /api/places/scan-competitor-menu-photo` | Multimodal Vision OCR for uploaded competitor menu photos or `Ctrl+V` delivery screenshots (returns structured items + auto-detected channel) |
| `POST /api/places/match-competitor-dishes` | Runs the 4-Tier Cross-Menu Matching Algorithm with `-25%` delivery normalization and `+RM 3.00` set-vs-ala-carte normalization |
| `GET /api/places/price-history?placeId=` | Stores/returns dated competitor menu price snapshots (recording date checked & delivery pin) |
| `POST /api/ai/parse-menu-photos` | Multimodal Vision OCR for the user's own printed menu / QR menu / POS item export (extracts dish, price, variant, protein) |
| `POST /api/ai/enrich-competitor-menus` | Enriches verified competitor dish tags/meal roles without inventing unverified prices |
| `POST /api/ai/feasibility-audit` | Synthesizes structured executive audit markdown grounded strictly in the computed 6-Factor, Deep Population, and 9-Category payload |
| `GET /api/docs/scoring-algorithm` | Downloads the complete mathematical specification in Markdown or HTML |
| `GET /downloads/*` | Serves static downloadable exports (PDFs, CSV templates, portable AI skill bundle) |

---

## 4. Core TypeScript Data Models

```ts
export interface DeepPopulationAnalysis {
  dosmBaseResidents: number;
  totalDormAndCondoResidents: number;
  deepResidentPopulation: number;
  deepDaytimeAndCampusPopulation: number;
  schoolUniversityHeadcount: number;
  officeWorkforceHeadcount: number;
  bankStaffVisitorHeadcount: number;
  hospitalClinicHeadcount: number;
  retailMallSupermarketHeadcount: number;
  factoryIndustrialHeadcount: number;
  transitHotelFitnessHeadcount: number;
  majorAnchorsDetected: Array<{
    categoryLabel: string;
    name: string;
    distanceLabel: string;
    estimatedHeadcount: number;
    headcountLabel: string;
    residentDormOrCondoPax: number;
  }>;
}

export interface CompetitorMenuItem {
  name: string;
  priceRm: number | null; // Strictly null if unverified — never fabricate
  category: 'main' | 'beverage' | 'dessert' | 'addon_side';
  channel: 'dine_in' | 'grabfood' | 'foodpanda' | 'directory' | 'ocr_photo';
  sourceLabel: string;
  checkedDate: string; // YYYY-MM-DD
  deliveryPinNote?: string;
}

export interface DishMatchResult {
  myDishName: string;
  myPriceRm: number;
  competitorName: string;
  competitorDishName: string;
  competitorRawPriceRm: number;
  competitorNormalizedDineInRm: number;
  setNormalizationAppliedRm: number; // +3.00 when normalizing ala-carte vs complete set
  deliveryMarkupDivisor: number; // 1.0, 1.15, or 1.25
  priceDiffRm: number;
  priceDiffPct: number;
  matchTier: 1 | 2 | 3;
  positioning: 'Better Value' | 'Fair Market' | 'Premium / Higher Priced';
  suggestedSafePriceIncreaseRm: number;
}
```

---

## 5. Security, Environment & Deployment Checklist

- `.env.example` (never commit secrets):
  - `GOOGLE_MAPS_API_KEY=` (optional; app degrades gracefully to OSM + Nominatim + Overpass)
  - `AI_API_KEY=` (Gemini / OpenAI / Anthropic server-side key for OCR & narrative audit)
  - `PORT=3000`
- Validate all incoming coordinates (`lat` in `[-90, 90]`, `lng` in `[-180, 180]`), sanitize external scraped HTML (never inject raw scraped HTML into `dangerouslySetInnerHTML`), and enforce fetch timeouts (`3.5s–6s`) on every external HTTP call so slow upstream portals never hang the UI.
- Build with `npm run build` and verify zero TypeScript / ESLint errors before shipping.


---
