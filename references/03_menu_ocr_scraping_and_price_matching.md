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
