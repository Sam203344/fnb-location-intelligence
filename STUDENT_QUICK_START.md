# Quick-Start Guide — Plug & Play With Your Own Data (v2.0)

This skill contains **only the logic, algorithms, and scoring formulas**—zero hardcoded cities, institutions, or prices. **You key in your own data** (any city, country, or currency), and ChatGPT or Claude analyzes it using the exact deterministic engine.

---

## Step 1: Load the Skill (Takes 10 Seconds)

- **ChatGPT (Free or Plus)**: Upload **1 file** — `fnb-location-intelligence-chatgpt-pack.md` — into a new chat, then paste:
  > *"Read the attached F&B Location Intelligence Skill Pack (v2.0) and activate it. Follow all formulas, scoring weights, risk ceilings, and zero-hardcoded-data rules strictly. Ask me for any missing inputs instead of assuming defaults."*
- **Claude.ai / Claude Desktop**: Keep `fnb-location-intelligence-skill.zip` zipped and upload under **Settings → Capabilities → Skills → Upload Skill**.
- **Claude Code / Codex**: Run `npx skills add <OWNER>/<REPO>`.

---

## Step 2: Copy, Fill In Your Own Data & Paste

Replace everything in `[brackets]` with your own real data (delete sections you don't need yet):

### Template 1 — Site Feasibility & Population Audit
```text
Audit this F&B site using the skill:

[Site & Concept]
- Country / City / Region: [e.g. City, State/Country]
- Address or Coordinates (lat, lng): [exact pin]
- Currency: [e.g. USD / SGD / MYR / THB / GBP]
- Premise Type & Floor Area: [Street / Mall floor, area]
- Scan Radii: core [0.5 km], context [1.0 km, 2.0 km], mega-anchor [1.5–2.2 km]
- Concept & Dietary Status: [cuisine, e.g. Halal / Pork-Free / Vegetarian / All-Welcome]
- Arrival Model: [walk_in_commuter / neighborhood_short_drive / destination_drive_to]
- Planned Average Ticket / Pax: [amount]

[Local Census & Income Data]
- Census Density (pax/km²) & Year: [number, source, year]
- Demographic Segment Shares (% summing to 100%): [seg A %, seg B %, ...]
- Income Bracket Shares (Lower / Middle / Upper %): [x% / y% / z%]
- Local Median Household Income & Typical Meal Budget/Pax: [amounts]
- Baseline Reference Market (for LPI = 1.00): [median income, annual rent/area, avg price tier]

[Nearby Anchors & Competitors]
- F&B Venue Counts: within 0.5 km = [n], 1.0 km = [n], 2.0 km = [n]
- Direct Rivals (same concept): [n] | Indirect Substitutes: [n]
- Nearby Major Buildings (name, distance, verified headcount or units, dorm/resident pax):
  1. [building / campus / hospital / office tower / factory / mall / condo]
- Published Commercial Occupancy % (Office / Mall): [x% / y%]
- Hybrid / WFH Attendance Multiplier: [e.g. 0.70–0.85]

[Financials — Optional]
- Monthly Rent: [amount] | Seats: [n]
- Weekday / Weekend Seat Turns: [x / y] | Target Occupancy %: [x%]
- Delivery Boost %: [x%] | COGS %: [x%] | Labor %: [x%] | Other OpEx %: [x%]
```

### Template 2 — Competitor Menu Photo OCR & Price Comparison
*(Attach a photo/CSV of your menu + photos/screenshots of competitors' menus)*
```text
OCR all attached menu images into verified dish-price tables (never guess missing prices).
- My channel: [dine_in / delivery]
- Observed delivery platform markup %: [e.g. 20% or 25%]
- Local staple/rice/side add-on price (for Set vs. Ala-Carte normalization): [amount]
- Max safe repricing step per dish: [amount]
Run the 4-tier matching algorithm and show underpriced dishes with repricing headroom.
```

### Template 3 — Monthly Daily Sales vs. Weather & Holidays
*(Attach your Daily Sales CSV: `Date, Revenue, Covers, DineIn, Delivery`)*
```text
Run the Sales Attribution Engine on this CSV:
- Outlet coordinates (lat, lng) & timezone: [lat, lng, timezone]
- Lunch trading window: [e.g. 11:00–14:59] | Dinner trading window: [e.g. 18:00–21:59]
- Public holidays & replacement days in this period: [dates or ask to verify]
- School / university break dates: [dates]
- Local disruptions (roadworks, mall events, closures, rival openings): [date + note]
```

### Template 4 — Build Your Own F&B Intelligence Web App
```text
Using Mode B (reference 05) and all formulas in references 01–04, scaffold the full-stack React + Vite + Tailwind + Express F&B Location & Menu Intelligence app configured for:
- Target country/region: [country]
- Currency: [symbol/code]
- Preferred census & weather APIs: [APIs]
```
