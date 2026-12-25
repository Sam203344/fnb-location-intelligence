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
