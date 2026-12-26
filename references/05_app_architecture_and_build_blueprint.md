# 05 — Configurable Full-Stack App Architecture & Build Blueprint

Use this blueprint in **Mode B** when a user wants to build or customize their own **F&B Location & Menu Intelligence Web Application** for **any country, city, or currency**, implementing all formulas from References `01`–`04` with zero hardcoded regional datasets.

---

## 1. Recommended Tech Stack

- **Frontend**: React 19 + TypeScript + Vite + Tailwind CSS v4 (`@import "tailwindcss";`) + `lucide-react` icons + `recharts` + `leaflet` / `react-leaflet` (interactive pin & radius map).
- **Backend**: Node.js + Express (`server.ts`, run via `tsx server.ts` in dev with Vite middleware on port `3000`; static `dist/` served in production).
- **Configurable Market Layer (`marketConfig.ts`)**: Keep country name, currency code, rounding convention, census API adapter, occupancy report defaults (blank until configured), holiday calendar adapter, and optional local menu directory adapters inside a single swappable configuration module—never inside core scoring formulas.
- **AI / Multimodal Vision Layer (Server-Side Only)**: Keep LLM/vision API calls strictly behind `/api/ai/*` server proxy routes (never expose private API keys to browser code).
- **Geospatial & Weather Providers (All Proxied Server-Side)**:
  - Google Places API (optional via `.env`) + OpenStreetMap Core API (`/api/0.6/map.json`) + Overpass API (mega-anchor buildings) + OSRM routing
  - Open-Meteo Historical Hourly API (global, no API key required) + configurable national meteorological API

---

## 2. Clean 4-Tab SaaS Information Architecture

Keep the interface flat, fast, and uncluttered—avoid walls of instructional notes:

1. **Global Persistent Navigation (Left Sidebar + Top Search Bar)**:
   - Location autocomplete input + optional Cuisine/Menu filter (blank = Auto-Match Best Concept) + configurable street-level scan radius pill (default `0.5 km`).
   - Core views:
     - **Site Overview & Interactive Map** (6-Factor Score, Deep Population + Mega-Anchors, Spatial Risk Ceilings, 7 Area Archetypes, 3-Tier Rent Benchmark)
     - **Competitors & Live Menus** (Nearby rivals, direct delivery/official links, live menu drawer, instant `Ctrl+V` screenshot paste / photo OCR)
     - **My Shop Sales & Menu Diagnostics** (4-Tab Workspace below)
     - **Revenue & P&L Simulator** (Single Site + Site A vs. Site B comparison + `3×3` sensitivity matrix)
     - **9-Category Data & Methodology** (Source timestamps, missing inputs, on-site verification checklist, scoring spec export)
2. **My Shop Sales & Menu Diagnostics — 4-Tab Workspace**:
   - **Tab 1: Overview & Action Plan** — 4 KPI cards (Monthly Revenue, Avg Margin %, Underpriced Dishes, Rain/Holiday Impact) + Top 5 Priority Actions.
   - **Tab 2: Menu Profit & Pricing** — Clean sortable table (`Dish | Category | Price | COGS% | Margin | Demand Score | Status`) + Photo/CSV menu import.
   - **Tab 3: Competitor Price Match** — Side-by-side matched comparison (`My Dish | Rival Dish | Channel/Set Norm | Variance % | Safe Reprice`) + Competitor Live Menu Drawer + `Ctrl+V` screenshot OCR.
   - **Tab 4: Sales & Weather Drivers** — Daily Sales CSV upload + interactive chart overlaying Lunch/Dinner rainfall (`mm`), regional holidays, school/uni breaks, and disruption log.

---

## 3. Complete Backend Express API Contract (19 Endpoints)

Implement external APIs, scrapers, geocoders, and AI OCR routes inside `server.ts` with short TTL caches (`15–30 min`) and strict request timeouts (`3.5s–6s`):

| Method & Route | Purpose |
| :--- | :--- |
| `GET /api/places/status` | Reports configured server-side providers without exposing secret keys |
| `GET /api/places/config` | Returns non-sensitive defaults (`defaultRadiusKm`, `currency`, `marketName`) |
| `GET /api/autocomplete?input=` | Address, mall, postcode, or restaurant autocomplete (Google Places + Nominatim fallback) |
| `GET /api/geocode?address=` | Resolves query to exact `{ lat, lng, formattedAddress, region }` |
| `GET /api/reverse-geocode?lat=&lng=` | Converts map pin drop into street address, district, and region/state |
| `GET /api/places/nearby?lat=&lng=&radiusKm=` | Parallel OSM + Places F&B venue scan, Unicode brand deduplication, and OSRM route distance |
| `GET /api/places/surrounding-buildings?lat=&lng=&radiusKm=` | Dual-radius Overpass + Places scan (core walk-in + `1.5–2.2 km` mega-anchors) returning categorized buildings & `deepPopulationAnalysis` |
| `GET /api/rental/market-benchmark?lat=&lng=&locationName=` | Configurable 3-Tier Commercial Rental Benchmark (Corner / Intermediate / Upper Floor) |
| `GET /api/weather/forecast?lat=&lng=&region=` | Configurable national weather API + Open-Meteo hourly precipitation proxy |
| `GET /api/places/full-menu?name=&lat=&lng=` | Live competitor menu scraper using configured country directory + delivery vendor resolvers |
| `POST /api/places/fetch-menu-url` | Fetches & parses a user-supplied menu or delivery URL |
| `POST /api/places/scan-competitor-menu-photo` | Multimodal Vision OCR for uploaded competitor menu photos or pasted delivery screenshots |
| `POST /api/places/match-competitor-dishes` | Runs the 4-Tier Cross-Menu Matching Algorithm with configurable delivery markup & staple add-on normalization |
| `GET /api/places/price-history?placeId=` | Stores/returns dated competitor menu price snapshots (recording date checked & delivery pin) |
| `POST /api/ai/parse-menu-photos` | Multimodal Vision OCR for the user's own menu / QR menu / POS export |
| `POST /api/ai/enrich-competitor-menus` | Enriches verified competitor dish tags/meal roles without inventing unverified prices |
| `POST /api/ai/feasibility-audit` | Generates structured narrative feasibility audit grounded strictly in computed scores & verified inputs |
| `GET /api/docs/scoring-algorithm` | Downloads the complete mathematical specification (`md` / `html`) |
| `GET /api/skill/download/:fileKey` | Binary-safe download endpoint (`Content-Disposition: attachment`, `no-store`) for exporting the AI skill bundle |

---

## 4. Core TypeScript Data Models

```ts
export interface VerifiedMetric<T> {
  value: T | null; // Strictly null when missing — never silently default
  source: string;
  checkedDate: string; // YYYY-MM-DD
  status: 'user_input' | 'live_api' | 'published_report' | 'missing';
}

export interface DeepPopulationAnalysis {
  censusBaseResidents: number | null;
  totalDormAndCondoResidents: number;
  deepResidentPopulation: number | null;
  deepDaytimeAndCampusPopulation: number;
  schoolUniversityHeadcount: number;
  officeWorkforceAdjustedHeadcount: number;
  bankStaffVisitorHeadcount: number;
  hospitalClinicHeadcount: number;
  retailMallAdjustedHeadcount: number;
  factoryIndustrialHeadcount: number;
  transitHotelFitnessHeadcount: number;
  majorAnchorsDetected: Array<{
    categoryLabel: string;
    name: string;
    distanceLabel: string;
    verifiedHeadcount: number | null;
    residentDormOrCondoPax: number;
    sourceNote: string;
  }>;
}

export interface CompetitorMenuItem {
  name: string;
  price: number | null; // Strictly null if unverified — never fabricate
  currency: string;
  category: 'main' | 'beverage' | 'dessert' | 'addon_side';
  channel: 'dine_in' | 'delivery_app' | 'directory' | 'ocr_photo';
  sourceLabel: string;
  checkedDate: string;
  deliveryPinNote?: string;
}

export interface DishMatchResult {
  myDishName: string;
  myPrice: number;
  competitorName: string;
  competitorDishName: string;
  competitorRawPrice: number;
  competitorNormalizedDineIn: number;
  setNormalizationApplied: number; // User's local staple add-on when normalizing ala-carte vs complete set
  deliveryMarkupDivisor: number; // 1.0 + observed delivery markup rate
  priceDiff: number;
  priceDiffPct: number;
  matchTier: 1 | 2 | 3;
  positioning: 'Better Value' | 'Fair Market' | 'Premium / Higher Priced';
  suggestedSafePriceIncrease: number;
}
```

---

## 5. Security, Environment & Deployment Checklist

- `.env.example` (never commit secrets):
  - `GOOGLE_MAPS_API_KEY=` (optional; degrades gracefully to OSM + Nominatim + Overpass)
  - `AI_API_KEY=` (server-side vision/LLM key for OCR & synthesis)
  - `WEATHER_API_BASE_URL=` (optional local meteorological API)
  - `DEFAULT_CURRENCY=` (e.g., `MYR`, `SGD`, `USD`, `GBP`)
  - `PORT=3000`
- Validate coordinates (`lat` in `[-90, 90]`, `lng` in `[-180, 180]`), sanitize all scraped HTML (never render raw HTML via `dangerouslySetInnerHTML`), enforce `3.5s–6s` upstream fetch timeouts, and verify zero TypeScript/lint errors before deploying.
