# 03 — Competitor Menu Ingestion, Multimodal OCR & 4-Tier Cross-Menu Price Matching

This reference defines the **country-agnostic** competitor menu collection pipeline, zero-hallucination multimodal OCR rules, channel/portion normalization equations, and the deterministic **4-Tier Cross-Menu Dish Matching Algorithm**.

---

## 1. Strict Zero-Hallucination Price Policy

- **Never fabricate or guess a competitor's exact menu price** when it is not verified from a live source, official menu, public directory, delivery app listing, or user-uploaded photo/screenshot/text.
- When a competitor has no publicly verifiable menu online:
  1. Direct the user to verify via official menu links, local delivery app searches, or maps menu tab.
  2. Ask the user to **paste a delivery app screenshot** or **upload a photo of the printed/wall menu** for OCR extraction.
  3. Always record a **dated snapshot** (`YYYY-MM-DD`), **channel** (`dine_in` / `delivery`), and **delivery pin/location** used (because prices and promos vary by branch and zone).

---

## 2. Multi-Tier Competitor Menu Ingestion Pipeline

Process sources in priority order—stop or merge once verified priced items are obtained:

### Tier 1: Clean Brand Normalization (Improve Search Hit Rate)
Before searching directories or delivery APIs, strip location suffixes and noise tokens so chains match cleanly:
- Strip parenthetical branch qualifiers: `(Downtown)`, `(Airport)`, `(Mall Name)`
- Strip trailing geographic, mall, plaza, branch, outlet, and legal-entity tokens (`Branch`, `Outlet`, `Mall`, `Plaza`, `Avenue`, `LLC`, `Ltd`, `Inc`, `Sdn Bhd`, `Pte Ltd`, `HQ`)
- Normalize smart apostrophes (`’` → `'`) and strip secondary non-matching script suffixes when a clean primary brand prefix exists
- Keep a short 2-word fallback brand query.

### Tier 2: Public Menu Price Directories (Configurable by Country)
If building an app (Mode B) or searching live (Mode A), configure the target country's public menu price directories:
- Query the directory's search API (e.g., WordPress REST `/wp-json/wp/v2/posts?search={cleanBrand}`) or HTML search page.
- **Strict Token Verification**: Confirm the matched title shares meaningful brand tokens (length `≥ 3`, excluding generic stop words like `restaurant`, `cafe`, `menu`, `price`, `official`) to prevent wrong-brand collisions.
- Parse HTML `<table>` rows (`Dish Name | Price`) and price-pattern lines, filtering out headers and obviously corrupt outliers outside the user's configured valid menu range (`{MIN_VALID_PRICE}` to `{MAX_VALID_PRICE}`).

### Tier 3: Live Delivery Platform Links & Resolvers
- Where a delivery platform provides a public vendor listing endpoint for the user's country, resolve the exact outlet URL using `(lat, lng)` + brand token matching.
- Otherwise build direct in-app search links using the cleaned brand name (never broken search-engine redirect hacks).

### Tier 4: User-Provided URL, CSV, Menu Photo, or Screenshot OCR
When the user uploads a photo (printed menu, wall board, QR menu, delivery app screen) or pastes menu text:
- Extract every visible priced item into structured JSON:
  ```json
  {
    "name": "[EXACT_DISH_NAME]",
    "category": "main | beverage | dessert | addon_side",
    "sizeOrVariant": "[VARIANT_OR_REGULAR]",
    "price": 0.00,
    "currency": "[USER_CURRENCY]",
    "channel": "dine_in | delivery_app | unknown",
    "proteinOrDietTag": "[USER_OR_DETECTED_TAG]",
    "isSetMeal": true,
    "notes": "[INCLUDED_SIDES_OR_DRINK]"
  }
  ```
- **OCR Rules**:
  - Expand multi-size columns into separate rows (e.g., Regular vs. Large).
  - Preserve bilingual/multilingual item names so cross-language matching works cleanly.
  - Detect delivery platform UI cues automatically to tag `channel = "delivery_app"` so delivery markup normalization applies.
  - Mark unreadable prices as `null` — never guess blurred digits.

---

## 3. Channel & Portion Normalization Rules

Normalize apples-to-apples **before** computing percentage price variance:

### A. Delivery Markup Normalization
When comparing **Your Dine-In Price** against a **Competitor's Delivery App Price**, strip the verified/user-supplied markup rate `{DELIVERY_MARKUP_RATE}` (e.g., `0.20` for 20%, `0.25` for 25%, or `0.15` for moderate chain promo markup):
$$\text{CompDineInEquiv} = \text{round}_2\left(\frac{\text{CompDeliveryPrice}}{1 + \text{DELIVERY\_MARKUP\_RATE}}\right)$$
*(If both sides are delivery prices from the same platform, use divisor `1.00`.)*

### B. Complete Set Meal vs. Ala-Carte Protein/Soup Normalization
- Detect **Complete Set / Carb Meal** (dish includes a base carb like rice, noodles, pasta, bread/bun, bento, don, combo, set meal, or meal box) vs. **Ala-Carte Meat/Soup Bowl** (standalone protein, curry, soup, or braised dish without carb base).
- If one side is a **Complete Set Meal** and the matched competitor dish is an **Ala-Carte Protein/Soup Bowl**, add the user's local staple/side add-on price **`+{STAPLE_ADDON_PRICE}`** to the ala-carte side before computing variance, and display the adjustment explicitly in the comparison note.

---

## 4. The 4-Tier Cross-Menu Dish Matching Algorithm

Match every user dish against competitor menu items using strict domain guards so beverages, sides, or mismatched proteins are never paired with main entrees:

### Step 1: Strict Meal Role Guard (`classifyMealRole`)
Assign every item to one bucket:
- `beverage` (coffee, tea, latte, juice, soda, milk tea, beer, smoothie, water, drink equivalents in any language)
- `dessert` (cake, tart, pastry, ice cream, pudding, waffle, sweet toast, shaved ice, dessert equivalents)
- `addon_side` (add-on, extra staple/rice/bread, egg, fries, nuggets, small side, appetizer, dumpling/roll side)
- `main` (all primary rice, noodle, meat, soup, burger, pizza, grill, bowl, and set meals)

**Hard Guard**: Never match across incompatible roles (`main` ↔ `main` only; `beverage` ↔ `beverage` only; `dessert` ↔ `dessert` only).

### Step 2: Protein Cut & Culinary Concept Group (`detectProteinCutGroup`)
Group items by exact protein cut + cooking archetype before lexical matching (define groups relevant to the user's cuisine/market, e.g., grilled chicken cutlet, fried chicken, braised/roasted pork, pork ribs/soup, beef steak/burger, beef noodle/brisket, fish fillet/head, prawn/seafood, tofu/vegetarian, curry/rendang, stir-fry noodle, soup noodle, specialty coffee, milk tea, local brewed coffee/tea, toast/breakfast).

### Step 3: Composite Similarity Scoring (4 Tiers)
1. **Tier 1 — Exact / Signature Dish Match (`90–100` confidence)**: Same normalized canonical dish name OR same culinary concept group + identical protein cut + same meal role.
2. **Tier 2 — Same Protein Cut & Cooking Style (`75–89` confidence)**: Same protein cut group + overlapping cooking style keywords (`grilled`, `fried`, `braised`, `steamed`, `curry`, `soup`, `dry`, `claypot`, `baked`) + same meal role.
3. **Tier 3 — Same Cuisine Concept Benchmark (`60–74` confidence)**: Same cuisine category and meal tier when no exact dish match exists — explicitly labeled **Category Peer Benchmark**.
4. **Tier 4 — No Comparable Match (`< 60`)**: Never force a weak match; report as *"Unique Signature Item (No Direct Local Rival Match)"*.

### Step 4: Value Positioning & Safe Repricing Formula
Let `priceDiff = myPrice - normalizedCompPrice` and `priceDiffPct = (priceDiff / normalizedCompPrice) × 100`:

| Variance Band (`priceDiffPct`) | Positioning Label | Strategic Action |
| :---: | :--- | :--- |
| **`≤ -5%`** | **Better Value (Underpriced)** | Repricing headroom exists. Calculate **Safe Price Step**: $\Delta_{\text{safe}} = \min\big(\text{MAX\_STEP},\ \text{round}_{\text{step}}(|\text{priceDiff}| \times 0.50)\big)$ using user's local currency max step & rounding increment |
| **`-5% to +5%`** | **Fair Market** | Hold price; protect margin via portion control or high-margin beverage/side bundles |
| **`> +5%`** | **Premium / Higher Priced** | Justify via visibly larger protein portion, included drink/side, or quality differentiation |
