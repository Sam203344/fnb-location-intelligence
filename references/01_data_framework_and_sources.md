# 01 — 9-Category F&B Data Framework & User Data Intake Specification

Every F&B site audit, sales diagnostic, and web application built with this skill structures intelligence across the **9-Category F&B Data Framework**. All regional data values are **supplied by the user or retrieved live from official public sources**—never hardcoded from another market.

---

## 1. The 9-Category F&B Data Framework

| # | Data Category | Typical Source Types | Collection Method & Known Limitations |
| :-: | :--- | :--- | :--- |
| **1** | **Outlet location, hours, nearby offices, residences, schools, malls, transit stations & competitors** | Mapping APIs + on-site audit (Google Places/Maps, OpenStreetMap, Overpass API, OSRM / OpenRouteService) | Anchor strictly to the outlet's exact pin `(lat, lng)`. Scan a tight walk-in core (recommended `0.5 km`), context rings (`1.0 km`, `2.0 km`), and a wider mega-anchor ring (`1.5–2.2 km`). Manually verify entrances, pedestrian crossings, mall floors, and active tenants. **Limitation**: Map pins show *where* businesses sit, not how many pedestrians pass the shopfront. |
| **2** | **Residential population & demographics** | National statistics bureau API / census download or user-supplied data | Match the outlet to the smallest available census geography and record the **census year** and **source**. Extract density (`pax/km²`), demographic/ethnic/segment mix (`%`), household income brackets, and median household income. **Limitation**: A district or constituency total cannot establish walking-catchment volume—must be blended with building/residential counts (`references/02`). |
| **3** | **Office occupancy & mall activity** | Published commercial property reports, mall directories, landlord/operator records, or user input | Supply published **office occupancy %**, **shopping complex occupancy %**, and realistic **hybrid/WFH daily attendance multiplier** (`0.0–1.0`). **Limitation**: Actual building attendance and hourly mall entrance/floor footfall require landlord records or timed manual counts on comparable weekdays and weekends. |
| **4** | **Transit & tourism activity** | Open transit ridership datasets, local tourism boards, or user input | Record nearest transit station(s) within walking/feeder distance and their station-level **daily boarding/alighting ridership**, plus broader tourism trends if relevant. **Limitation**: Station volume does not equal street-side footfall past a specific shopfront. |
| **5** | **Public holidays, school breaks & festive dates** | Official government holiday gazettes, education ministry calendars, nearby university academic calendars | Extract dates **for the exact state/province/region**, including **observed replacement/substitute holidays** when a holiday falls on a weekend and later revisions. Record source and date checked. Join directly to the outlet's trading calendar. |
| **6** | **Rain, seasonal weather & floods** | National meteorological APIs + Open-Meteo Historical Hourly API (global, no API key required) | Query hourly precipitation (`mm`) by exact coordinates `(lat, lng)` and timezone. Evaluate impact strictly during **meal trading windows** (e.g., Lunch & Dinner hours) rather than misleading 24-hour totals. Cross-check local flood/road closure notices against outlet logs. |
| **7** | **Reviews, ratings & relative busyness** | Public places APIs, maps listings, verified owner analytics APIs (e.g., Google Business Profile) | Record competitor rating, review count, price tier, and review sample. For managed outlets, pull paginated reviews, directions requests, and call clicks. **Limitation**: Relative busyness charts (`0–100%`) do not equal absolute headcount. |
| **8** | **Competitor prices, promotions, openings & closures** | Official menus, social pages, public price directories, delivery platforms, or user-uploaded photos/screenshots | Save **dated snapshots** (`YYYY-MM-DD`) of comparable dishes, prices, promotions, and availability—always recording the **delivery pin/address** and **channel** (`dine_in` vs. `delivery`). **Limitation**: Competitor revenue and order volumes are private. |
| **9** | **Mall events, roadworks, parking & access changes** | Venue/mall event calendars, municipal notices, transit alerts, building management notices, outlet logs | Maintain a structured **Disruption & Access Log** recording date range, event category (roadwork, atrium event, parking closure, transit outage, nearby rival opening), affected entrances/hours, and directional impact assigned to specific trading periods. |

---

## 2. User Data Intake Schema (Key In Your Own Market Data)

Do not assume any regional defaults. Populate these fields from **user input** or **verified live lookup**, marking any unavailable item as `[MISSING INPUT]`:

### A. Geography, Census & Market Baseline
```yaml
country: "[USER_COUNTRY]"
region_or_state: "[USER_STATE_OR_PROVINCE]"
district_or_submarket: "[USER_DISTRICT]"
exact_address_or_pin: "[STREET_ADDRESS_OR_MALL_FLOOR]"
latitude: null
longitude: null
timezone: "[IANA_TIMEZONE, e.g. UTC+8 / America/New_York]"
currency_code: "[ISO_CODE, e.g. MYR / SGD / USD / THB / GBP / AUD]"

census_source_and_year: "[SOURCE_NAME + YEAR]"
district_density_per_sqkm: null        # pax / km²
local_median_household_income: null    # monthly, in local currency
local_avg_meal_budget_per_pax: null    # typical everyday meal spend per person
demographic_segment_shares_pct: {}     # user-defined segments summing to 100%
income_bracket_shares_pct:             # summing to 100%
  lower: null
  middle: null
  upper: null
persona_shares_pct:                    # summing to 100%
  working_professionals: null
  students: null
  families: null
  expats_or_tourists: null

# Baseline reference market used to anchor LPI = 1.00 (user chooses any benchmark city/corridor)
lpi_baseline_market:
  name: "[USER_BASELINE_CORRIDOR]"
  median_household_income: null
  annual_rent_per_area_unit: null      # e.g., per sq ft or per sq m per year
  avg_observed_price_tier: null        # e.g., mean of 1–4 price-tier scale
```

### B. Commercial Occupancy & Transit Parameters
```yaml
occupancy_source_and_date: "[REPORT_OR_LANDLORD + DATE]"
office_occupancy_pct: null             # 0–100 (applied to office headcount)
hybrid_wfh_attendance_multiplier: null # 0.0–1.0 (e.g., Tue–Thu peak vs Mon/Fri)
mall_occupancy_pct: null               # 0–100 (applied to mall footfall)
nearest_transit_stations:              # optional list within feeder radius
  - name: "[STATION_NAME]"
    distance_km: null
    daily_ridership: null
    source_and_year: "[SOURCE + YEAR]"
```

### C. Holiday, Academic & Weather Windows
```yaml
public_holidays_in_period:             # include substitute/replacement dates
  - date: "[YYYY-MM-DD]"
    name: "[HOLIDAY_NAME]"
    scope: "national | regional | replacement"
    source_checked: "[SOURCE + DATE]"
school_and_university_breaks:
  - start_date: "[YYYY-MM-DD]"
    end_date: "[YYYY-MM-DD]"
    label: "[TERM_BREAK_NAME]"
trading_windows:
  lunch_hours: "[e.g. 11:00–14:59]"
  dinner_hours: "[e.g. 18:00–21:59]"
rain_impact_thresholds_mm:             # user-calibratable; recommended starting bands
  dry: "0"
  light: "0.5–3.0"
  moderate_heavy: "3.1–10.0"
  storm_flood_risk: "> 10.0"
```

---

## 3. Global Open Weather Endpoint (No API Key Required)

When coordinates `(lat, lng)` and date range are supplied, historical hourly precipitation can be fetched globally via **Open-Meteo**:

```text
GET https://archive-api.open-meteo.com/v1/archive?latitude={lat}&longitude={lng}&start_date={YYYY-MM-DD}&end_date={YYYY-MM-DD}&hourly=precipitation,rain&timezone={URL_ENCODED_TIMEZONE}
```

For real-time forecasts and official thunderstorm/flood warnings, connect the user's **local national meteorological agency API** (configurable in `.env` when building an app).

---

## 4. Mandatory Data Integrity & Source-Stamping Rules

1. **Record Provenance**: Every populated field carries `{ value, source, checkedDate, verificationStatus: "user_input" | "live_api" | "published_report" | "missing" }`.
2. **Never Backfill Quietly**: If occupancy, census density, or building headcount is unavailable, output the calculation transparently showing `[MISSING INPUT]` and explain how to measure or obtain it—do **not** substitute numbers from another city or country.
3. **Separate Verified Facts from Qualitative On-Site Checks**: Always append a concise list of what remains unverified off-site (pedestrian count directly outside the door, queue times, parking friction, landlord building attendance, competitor daily sales).
