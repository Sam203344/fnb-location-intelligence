# 02 — Deep Building-Anchored Population, 6-Factor Feasibility Score & LPI Engine

This reference defines the exact, **location-agnostic** catchment population formulas, building-anchored sizing rules, 6-factor weighted feasibility scoring model (`0–100`), hard risk ceilings, continuous Location Price Index (`LPI`), 7 land-use area archetypes, and 3-tier rental benchmark framework.

**All input values** (density, building headcounts, occupancy, demographic shares, income brackets, rent, and baseline ratios) **must come from user input or verified live sources**.

---

## 1. Dual-Radius Geospatial Scan & Building-Anchored Deep Population Engine

Flat census density (`Area × DistrictDensity`) severely undercounts high-rise residential clusters, university campuses, hospitals, office towers, and industrial complexes. Always combine census density with detected nearby anchors:

### Step 1: Dual-Radius Scan Strategy
1. **Street-Level Core Scan** (recommended default: `0.5 km` walk-in radius): Captures direct/indirect F&B competitors, shophouses, banks, clinics, marts, and immediate pedestrian access.
2. **Contextual Density Check** (`1.0 km` and `2.0 km` rings): Measures neighborhood pull and identifies isolated or drive-to-dine environments.
3. **Mega-Anchor Building Scan** (recommended: `1.5 km – 2.2 km` ring): Explicitly queries mapping/building layers (e.g., OSM/Overpass `amenity~"university|college|hospital"`, `building~"university|hospital|industrial|office|apartments|condominium|dormitory"`) so major campuses, hospitals, office towers, or industrial estates just outside `0.5 km` are **never missed**.

### Step 2: Building / Anchor Headcount Input Rules (No Hardcoded Institution Numbers)
For every detected major building, obtain **actual published or user-provided capacity/headcount** (never invent or reuse fixed institution totals from another city):

| Anchor Category | How to Obtain / Calculate Verified Headcount | Dorm / Resident Pax Input |
| :--- | :--- | :--- |
| **Universities & Colleges** | Enrolled students + faculty/staff (official annual report / website / user input); flag semester-break volatility | On-campus hostel/dorm bed capacity (if known) |
| **Primary / Secondary Schools** | Enrolled student count + teaching/admin staff (note drop-off/pick-up traffic friction) | Usually `0` unless boarding school |
| **Hospitals & Medical Centers** | Staff + daily outpatient/visitor volume (or bed count × operator-provided visitor ratio) | Usually `0` |
| **Office Towers & Corporate Blocks** | Total net lettable area / desks (or user-provided headcount) × `office_occupancy_pct` × `hybrid_wfh_attendance_multiplier` | `0` |
| **Condominiums / Apartments / Hostels** | `units × avg_household_or_occupants_per_unit × residential_occupancy_rate` (all supplied by user/census) | Same value |
| **Shopping Malls / Retail** | Published daily footfall (or nearest-entrance count) adjusted by `mall_occupancy_pct` | `0` |
| **Factories / Industrial Estates** | Shift-weighted daily workforce (user/operator input; note subsidized canteen dining) | `0` (unless worker dorms exist inside pin radius) |
| **Transit Stations / Hotels / Fitness** | Station daily ridership, occupied hotel rooms × guests/room, or active daily gym/club visits | `0` (or occupied hotel guests separately noted) |

*(Optional: Mark each anchor with tier `mega_anchor`, `major_anchor`, or `standard` based on relative share of total catchment—e.g., `mega_anchor` if a single building represents a dominant share of daily footfall.)*

### Step 3: Deep Population Blending Equations

Let $\text{AreaSqKm} = \pi \times R_{\text{km}}^2$ and $\text{CensusBaseResidents} = \text{round}(\text{AreaSqKm} \times \text{UserDistrictDensityPerSqKm})$.

1. **Deduplicated Residential & Hostel Pax**:
   - Sum `residentDormOrCondoPax` from detected residential/hostel buildings.
   - Add campus dorm residents from universities **only if** those hostels are **not** already counted inside the residences list (prevents double counting).
2. **Deep Resident Population**:
   $$\text{DeepResidentPopulation} = \text{round}\big(0.65 \times \text{CensusBaseResidents} + 0.85 \times \text{TotalDormAndCondoResidents}\big)$$
3. **Deep Daytime & Institutional Footfall**:
   $$\text{DeepDaytimePopulation} = \text{Schools/Uni} + \text{Offices}_{\text{adj}} + \text{Banks} + \text{Hospitals/Clinics} + \text{Malls/Retail}_{\text{adj}} + \text{Factories} + \text{Transit/Hotels/Fitness}$$
   *(Where $\text{Offices}_{\text{adj}} = \text{GrossOfficeCapacity} \times \text{OfficeOccupancyRate} \times \text{HybridWFHMultiplier}$.)*
4. **Unique Daily Catchment (No Double Counting)**:
   $$\text{TotalUniqueCatchment} = \text{DeepResidentPopulation} + \max\big(0,\ \text{DeepDaytimePopulation} - \text{DeepResidentPopulation}\big)$$

---

## 2. Six-Factor Weighted Composite Feasibility Score (`0–100`)

Every site-to-concept evaluation computes a deterministic weighted composite index:

$$\text{CompositeScore} = \text{round}\big(0.22 \cdot F_1 + 0.18 \cdot F_2 + 0.18 \cdot F_3 + 0.16 \cdot F_4 + 0.14 \cdot F_5 + 0.12 \cdot F_6\big)$$

| Factor | Dimension | Weight | Range | Core Mathematical Driver |
| :---: | :--- | :---: | :---: | :--- |
| **$F_1$** | **Menu Demand & Demographic / Dietary Fit** | **22%** | `22–99` | $\sum (S_{\text{segment}} \cdot A_{\text{segment}})$ across user-defined demographic/cultural segments + dietary certification boost |
| **$F_2$** | **Target Audience & Persona Alignment** | **18%** | `25–98` | $\text{round}((P_{\text{prof}}W_{\text{prof}} + P_{\text{student}}W_{\text{student}} + P_{\text{family}}W_{\text{family}} + P_{\text{expat}}W_{\text{expat}}) \times 105)$ |
| **$F_3$** | **Price Fitness & Location Price Index (LPI)** | **18%** | `24–98` | $0.90 \cdot \text{IncomeFitScore} + 10 - \text{PriceElasticityPenalty}$ |
| **$F_4$** | **Traffic, Footfall Type & Multi-Radius Spatial Fit** | **16%** | `22–98` | Arrival model fit (`walk_in_commuter`, `neighborhood_short_drive`, `destination_drive_to`) across `0.5 / 1.0 / 2.0 km` |
| **$F_5$** | **Area Supply & Demand Balance** | **14%** | `18–98` | $\text{DemandIndex} - \text{SupplyPenalty}$ (with anti-false-white-space low-density penalty) |
| **$F_6$** | **Community Environment, Shift Exodus & Weather** | **12%** | `18–98` | `74` + Micro-Env (`0.65×`) + Industrial shift + Multi-radius risk + Delivery weather buffer (`0.20 × DeliveryShare%`) |

### Detailed Factor Equations

#### $F_1$ — Menu Demand & Demographic / Dietary Fit (`22%`)
- $\text{WeightedAffinity} = \sum_{k} (S_k \cdot A_k)$, where $S_k$ are the user's census segment shares (summing to `1.0`) and $A_k \in [0, 1]$ is the concept's cultural/dietary dining affinity for segment $k$.
- **Industrial / Subsidized Canteen Exclusion**: In manufacturing zones where non-citizen workers eat primarily in subsidized factory canteens/hostels, set their commercial dining share and affinity to `0`.
- **Majority Core Calibration**:
  - When a segment that freely consumes a restricted-diet concept represents `≥ 50%` of catchment: $\text{WeightedAffinity} = \min(0.92, \text{WeightedAffinity} \times 1.15)$.
  - When a strict-certification-requiring segment represents `≥ 55%` of catchment:
    - Officially certified concept: $A_{\text{strict}} = \min(0.98, A_{\text{strict}} \times 1.05)$
    - Uncertified "friendly/free-from" concept: cap $A_{\text{strict}} \le 0.58$
- **Dietary Certification Priority Boost**: When segments requiring strict certification together reach `≥ 65%`, add `+8 pts` (officially certified) or `+3 pts` (friendly/free-from).
- $F_1 = \text{clamp}_{[22, 99]}(\text{round}(\text{AddressablePopulationPct} + \text{CertificationBoost}))$.

#### $F_2$ — Target Audience & Persona Alignment (`18%`)
Match user-provided persona shares ($P_{\text{prof}}, P_{\text{student}}, P_{\text{family}}, P_{\text{expat}}$, summing to `1.0`) against concept persona weights ($W \in [0.35, 1.0]$; `0` for non-commercial expat/worker share in pure industrial zones, `0.96` for daytime worker lunch concepts, `0.28` for evening concepts in industrial zones):
$$F_2 = \text{clamp}_{[25, 98]}\Big(\text{round}\big(\sum (P_i \cdot W_i) \times 105\big)\Big)$$

#### $F_3$ — Price Fitness & Elasticity (`18%`)
- $\text{IncomeFitScore} = \text{round}(100 \times (S_{\text{lower}}I_{\text{lower}} + S_{\text{middle}}I_{\text{middle}} + S_{\text{upper}}I_{\text{upper}}))$
- $\text{TicketBudgetRatio} = \text{AvgTicketPax} / \text{LocalAvgMealBudgetPerPax}$ *(if budget is missing, flag `[MISSING INPUT]`)*
- $\text{PriceElasticityPenalty} = \begin{cases} \min(34,\ \text{round}((\text{TicketBudgetRatio} - 1.25) \times 38)) & \text{if } \text{TicketBudgetRatio} > 1.25 \\ 0 & \text{otherwise} \end{cases}$
- $F_3 = \text{clamp}_{[24, 98]}(\text{round}(0.90 \cdot \text{IncomeFitScore} + 10 - \text{PriceElasticityPenalty}))$.

#### $F_4$ — Multi-Radius Spatial & Arrival Fit (`16%`)
- **Walkability Bin (`WalkVal`, from F&B pin count $N_{0.5\text{km}}$)**:
  - `≥ 15` → `92` | `10–14` → `80` | `5–9` → `54` | `< 5` → $\max(24, 30 + 4 \cdot N_{0.5\text{km}})$
- **Transit / Catchment Bin (`TransitVal`, from $N_{1.0\text{km}}$)**:
  - Industrial zone → `42` | `≥ 15` → `88` | `10–14` → `74` | `< 10` → $\max(32, 38 + 3 \cdot N_{1.0\text{km}})$
- **Arrival Model Logic**:
  - `walk_in_commuter`: If $N_{0.5\text{km}} < 10$ and $N_{1.0\text{km}} \le 10$ → `66` (daytime worker lunch) else `34`; if $N_{0.5\text{km}} < 10$ → `52`; else $\text{round}(0.65 \cdot \text{WalkVal} + 0.35 \cdot \text{TransitVal})$.
  - `destination_drive_to`: If $N_{2.0\text{km}} \le 10$ → `38`; else if evening concept without evening ecosystem → `36`; else `88`.
  - `neighborhood_short_drive`: If $N_{2.0\text{km}} \le 10$ → `56` (daytime lunch) else `36`; else if evening without evening ecosystem → `40`; else `84` (or `74` if non-daytime in low-density core).
- $F_4 = \text{clamp}_{[22, 98]}(\text{ArrivalFitRaw})$.

#### $F_5$ — Supply & Demand Balance (`14%`)
- `LowDensityPenalty`: `26` if $N_{2.0\text{km}} \le 10$; `18` if $N_{\text{radius}} < 10$ and $R \le 1.0\text{ km}$; `14` if $N_{\text{radius}} < 10$; else `0` (prevents barren zones from falsely scoring as high white-space opportunities).
- $\text{DemandIndex} = \text{clamp}_{[18, 98]}(\text{round}(0.45 F_1 + 0.22 F_2 + 0.18 F_3 + 0.15 F_4 - \text{LowDensityPenalty}))$.
- `SupplyPenalty`:
  - Daily certified staple in majority core: $\min(18,\ 4.0 \cdot N_{\text{direct}} + 1.2 \cdot N_{\text{indirect}})$
  - All other concepts: $\min(46,\ 10.5 \cdot N_{\text{direct}} + 2.4 \cdot N_{\text{indirect}})$
- $F_5 = \text{clamp}_{[18, 98]}(\min(F_1 + 6,\ \text{round}(\text{DemandIndex} - \text{SupplyPenalty} + (N_{\text{radius}} \ge 10\ ?\ 6 : -8))))$.

#### $F_6$ — Community Environment, Shift Exodus & Weather (`12%`)
$$\text{EnvBase} = 74 + \text{round}(0.65 \cdot \Delta_{\text{MicroEnv}}) + \Delta_{\text{Industrial}} + \Delta_{\text{MultiRadiusRisk}}$$
- $\Delta_{\text{Industrial}}$: `+12` (daytime worker lunch), `-24` (evening concept), `-8` (general concept), `0` (non-industrial).
- $\Delta_{\text{MultiRadiusRisk}}$: `-28` ($N_{2.0\text{km}} \le 10$), `-22` ($R \le 0.5\text{ km}$ & $N_{0.5\text{km}} < 10$), `-18` ($R \le 1.0\text{ km}$ & $N_{1.0\text{km}} \le 10$), `-14` ($N_{\text{radius}} < 10$), else `0`.
- $\text{WeatherDeliveryBonus} = \text{round}(0.20 \cdot \text{DeliverySharePct})$.
- $F_6 = \text{clamp}_{[18, 98]}(\text{EnvBase} + \text{WeatherDeliveryBonus})$.

---

## 3. Hard Multi-Radius Risk Ceilings & Grading Matrix

Apply these hard ceilings after calculating the raw composite score:

1. **Isolated / Low-Density Zone ($N_{2.0\text{km}} \le 10$)**: Multiply by `0.68`, cap at `56` (daytime worker lunch) or `44` (others).
2. **Low Core Walk Density ($R \le 0.5\text{ km}$ & $N_{0.5\text{km}} < 10$)**: Multiply by `0.74`, cap at `42` (walk-in), `62` (daytime lunch), or `52` (others).
3. **Low Neighborhood Density ($R \le 1.0\text{ km}$ & $N_{1.0\text{km}} \le 10$)**: Multiply by `0.78`, cap at `46` (walk-in), `66` (daytime lunch), or `56` (others).
4. **Drive-To-Dine Mismatch**: Walk-in commuter concept in a drive-to-dine area → $\min(52,\ \text{Score} - 20)$.
5. **Industrial Post-Work Exodus**: Evening-dependent concept in an industrial zone without an evening dining cluster → $\min(54,\ \text{Score} - 18)$.
6. **Dietary / Cultural Hard Ceiling**:
   - Restricted-diet concept in a `≥ 60%` non-consuming majority → $\text{clamp}_{[22, 46]}(\text{round}(\text{Score} \times 0.62))$.
   - Addressable population reach `< 45%` → $\text{clamp}_{[24, 54]}(\text{Score})$.

### Commercial Grade Matrix
| Score | Grade | Tier Label | Operational Verdict |
| :---: | :---: | :--- | :--- |
| `88–98` | **A+** | Prime Flagship Fit | Go — strong conviction flagship site |
| `84–87` | **A** | High-Conviction Match | Go — strong repeat velocity |
| `80–83` | **A-** | Strong Fundamentals | Go — differentiate via combos & speed |
| `75–79` | **B+** | Favorable / Calibrated Fit | Proceed with strict rent-to-revenue discipline |
| `70–74` | **B** | Competitive & Balanced | Conditional — win via signature anchoring & delivery |
| `64–69` | **B-** | Margin Sensitive | Caution — optimize labor scheduling & menu mix |
| `54–63` | **C** | Sub-Optimal Match | Re-price, adjust hours, or re-concept |
| `< 54` | **D** | High Operating Risk | Avoid — density, exodus, or demographic mismatch |

---

## 4. Continuous Location Price Index (LPI) — User-Calibrated

Let the **user pick any baseline reference market (`LPI = 1.00`)** in their own country and currency:

$$\text{RawLPI} = 0.25 \cdot \text{IncomeRatio} + 0.20 \cdot \text{RentRatio} + 0.30 \cdot \text{HubFactor} + 0.25 \cdot \text{ObservedPriceRatio}$$

- **$\text{IncomeRatio}$**: $\text{clamp}_{[0.65, 1.35]}(\text{LocalMedianIncome} / \text{BaselineMedianIncome})$
- **$\text{RentRatio}$**: $\text{clamp}_{[0.65, 1.40]}(\text{LocalAnnualRentPerUnit} / \text{BaselineAnnualRentPerUnit})$
- **$\text{HubFactor}$** (classify the user's micro-location into one of 6 commercial tiers):
  - `1.38`: Prime Metropolitan Core / Flagship CBD
  - `1.18`: Affluent Lifestyle / High-Income Enclave
  - `1.00`: High-Velocity Urban Commercial Corridor
  - `0.88`: Regional Commercial / Suburban Growth Hub
  - `0.78`: Value-Driven Heartland / Community Hub
  - `0.72`: Industrial / Factory Workforce Zone *(hard cap `LPI ≤ 0.80`)*
- **$\text{ObservedPriceRatio}$**: Mean mapped price tier (`$`=1, `$$`=2, `$$$`=3, `$$$$`=3.8) ÷ `BaselineMeanPriceTier`, clamped `[0.70, 1.30]`.
- **Psychological Menu Rounding**: Apply the user's local currency rounding convention (e.g., `.00 / .50 / .90` or `.00 / .95`).
- **Delivery Markup Calibration**: Apply the user's actual observed platform markup % (do not hardcode if different across platforms/regions).

---

## 5. Land-Use Area Archetypes (7 Archetypes) & 3-Tier Rent Benchmark Framework

### 7 Land-Use Archetypes
Industrial & Manufacturing, Residential, Corporate Office, Shopping Mall & Retail, School & University, Transit & Commuter Hub, Hospital & Healthcare:
- $\text{CatchmentBoost} = \min(18,\ \text{round}(0.45 \times \text{CatchmentShare\%}))$
- $\text{SupplyPenalty} = \text{round}(\max(0,\ \text{SupplyScore} - 30) \times 0.28)$
- $\text{ArchetypeMatchScore} = \text{clamp}_{[42, 97]}(\text{round}(0.82 \times \text{DemandScore} + \text{CatchmentBoost} - \text{SupplyPenalty}))$
- **Status**: `High Opportunity Void` (`Match ≥ 84` & `Supply ≤ 58`), `Strong Market Match` (`Match ≥ 75`), `Highly Saturated` (`Supply ≥ 78`), else `Competitive / Balanced`.

### 3-Tier Commercial Rental Benchmark (Supply Local Market Comps)
Always compare rent across 3 physical tiers using the user's **local property portal listings and standard unit size**:
1. **Corner / High-Exposure Main-Road Ground Floor** *(typically highest premium multiple over intermediate unit)*
2. **Intermediate Ground Floor** *(core benchmark; evaluate Rent-to-Revenue against user's target threshold—e.g., often `≤ 10–12%` street shop, `≤ 15–18%` high-footfall mall)*
3. **Upper Floor / Walk-Up Unit** *(discount tier; typically viable only for destination concepts, group dining, social-pull cafes, or delivery kitchens)*
