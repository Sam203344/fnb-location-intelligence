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
