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
