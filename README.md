# F&B Location & Menu Intelligence Skill

A portable, dual-platform AI Skill for **Claude** (Claude.ai, Claude Code, Claude Desktop), **ChatGPT** (Free ChatGPT, Custom GPTs, ChatGPT Projects), and **OpenAI Codex** that applies production Malaysian & SEA F&B site feasibility logic, deep building-anchored population modeling, competitor menu price scraping/OCR, sales-vs-weather/holiday diagnostics, and P&L simulation—or rebuilds the full-stack web application from scratch.

> **Students — Fastest 10-Second Plug & Play (Zero Coding!)**
> - **ChatGPT (Free or Plus)**: Download **`fnb-location-intelligence-chatgpt-pack.md`**, upload that **1 file** into any new ChatGPT chat, and type: *"Read the attached F&B Location Intelligence Skill Pack and activate it."*
> - **Claude.ai / Claude Desktop**: Upload **`fnb-location-intelligence-skill.zip`** directly under **Settings → Capabilities → Skills → Upload Skill**.
> - See **[STUDENT_QUICK_START.md](./STUDENT_QUICK_START.md)** for step-by-step instructions and 3 ready-to-paste test prompts.

---

## What This Skill Does

### Mode A — Run Live F&B Site, Menu & Sales Audits in Chat
- **9-Category Malaysia F&B Data Framework**: OpenDOSM/Kawasanku census geography, JPPH/NAPIC H1 2025 office & mall occupancy, `data.gov.my` Rapid Rail ridership, BKPP/JPM state holidays + replacement days, KPM/university breaks, and METMalaysia + Open-Meteo hourly lunch/dinner rainfall.
- **Deep Building-Anchored Population Engine**: Automatically detects mega-anchors within `1.5–2.2 km` (universities like Xiamen University Malaysia / Sunway / UM, hospitals, high-rise office towers, factories, malls, condos/hostels) and blends institutional headcounts with DOSM census density.
- **6-Factor Weighted Feasibility Score (`0–100`)**: Deterministic scoring with multi-radius spatial risk ceilings, industrial post-5:30 PM exodus caps, Halal/ethnic affinity math, and continuous **Location Price Index (`LPI`)**.
- **Competitor Menu Price Matching & OCR**: Extracts prices from menu photos or delivery app screenshots, strips delivery markups (`-20%` to `-25%`), normalizes Set vs. Ala-Carte (`+RM 3.00`), and flags underpriced dishes with safe repricing headroom—with **zero fabricated prices**.
- **Menu Engineering & P&L Breakeven**: Item-level COGS/gross margin matrix, daily sales vs. hourly rainfall/holiday attribution, 5-year saturation forecast, and 3×3 revenue sensitivity table.

### Mode B — Build / Clone the Full-Stack Web App
- Complete React + TypeScript + Tailwind + Express (`server.ts`) architecture blueprint, all 19 `/api/*` endpoints, live Malaysia menu scrapers (`menuprices.my`, `malaysiamenu.com`, Foodpanda Malaysia vendor API), TypeScript interfaces, and a clean 4-tab SaaS UI.

---

## Install from GitHub (Self-Install Guide)

Replace `<OWNER>/<REPO>` below with your GitHub username and repository name after pushing this folder to GitHub.

### Option 1: Universal CLI (Claude Code, Codex, Cursor, Windsurf)
```bash
npx skills add <OWNER>/<REPO>
```

### Option 2: One-Line Shell Installer (Claude Code & OpenAI Codex)
```bash
curl -fsSL https://raw.githubusercontent.com/<OWNER>/<REPO>/main/install.sh | bash
```
Target a specific tool if preferred:
```bash
# Install for Claude Code only (~/.claude/skills/fnb-location-intelligence)
curl -fsSL https://raw.githubusercontent.com/<OWNER>/<REPO>/main/install.sh | bash -s -- --claude

# Install for OpenAI Codex only (~/.agents/skills/fnb-location-intelligence)
curl -fsSL https://raw.githubusercontent.com/<OWNER>/<REPO>/main/install.sh | bash -s -- --codex

# Install into the current repository only (./.claude/skills & ./.agents/skills)
curl -fsSL https://raw.githubusercontent.com/<OWNER>/<REPO>/main/install.sh | bash -s -- --project
```

### Option 3: Manual Git Clone (Claude Code or Codex)
```bash
# For Claude Code
git clone https://github.com/<OWNER>/<REPO>.git ~/.claude/skills/fnb-location-intelligence

# For OpenAI Codex
git clone https://github.com/<OWNER>/<REPO>.git ~/.agents/skills/fnb-location-intelligence
```

### Option 4: Claude.ai Web & Claude Desktop (No Coding Required)
1. Download the `.zip` archive of this skill (or click **Code → Download ZIP** on GitHub, making sure `SKILL.md` is inside the top folder).
2. Open **Claude.ai** (or Claude Desktop) → **Settings** → **Capabilities** → **Skills**.
3. Click **Upload Skill** and select the `.zip` file.
4. Enable the skill—Claude will automatically invoke it whenever you ask about F&B locations, catchment populations, competitor menus, or building an F&B intelligence app.

### Option 5: ChatGPT Custom GPT (No Coding Required)
1. Open ChatGPT → **Explore GPTs** → **Create** → **Configure**.
2. Name it **F&B Location & Menu Intelligence**.
3. Open `CHATGPT_INSTRUCTIONS.md`, copy the full contents, and paste into **Instructions**.
4. Under **Knowledge**, upload all 5 markdown files from the `references/` folder:
   - `references/01_data_framework_and_sources.md`
   - `references/02_population_and_catchment_engine.md`
   - `references/03_menu_ocr_scraping_and_price_matching.md`
   - `references/04_diagnostics_pnl_and_revenue_model.md`
   - `references/05_app_architecture_and_build_blueprint.md`
5. Enable **Web Search** and **Code Interpreter & Data Analysis**, then click **Save**.

### Option 6: ChatGPT Projects
1. Create a new **Project** in ChatGPT.
2. Paste `CHATGPT_INSTRUCTIONS.md` into **Project Instructions**.
3. Upload the 5 files from `references/` into **Project Files**.

---

## How to Publish This Skill to Your Own GitHub Repo

```bash
unzip fnb-location-intelligence-skill.zip
cd fnb-location-intelligence
git init
git add .
git commit -m "Initial release: F&B Location & Menu Intelligence Skill"
git branch -M main
git remote add origin https://github.com/<YOUR-USERNAME>/fnb-location-intelligence.git
git push -u origin main
```

Once pushed, anyone can install your skill with `npx skills add <YOUR-USERNAME>/fnb-location-intelligence` or the `curl | bash` one-liner above.

---

## Example Prompts to Try

**Site Feasibility & Deep Population Audit**
> "Use the F&B Location Intelligence skill to audit a ground-floor 1,540 sq ft shoplot near Sunsuria City / Xiamen University Malaysia for a Pork-Free Kopitiam with RM 18 average check and RM 8,500 monthly rent. Include the mega-anchor population breakdown, 6-factor score, and breakeven covers."

**Competitor Menu OCR & Price Comparison**
> "Here are photos of my menu and 2 nearby competitors' GrabFood screenshots. Extract all prices via OCR, normalize delivery markups and set vs. ala-carte portions, and tell me which of my dishes are underpriced."

**Daily Sales vs. Weather & Holidays Diagnostic**
> "Analyze this uploaded monthly daily sales CSV for our Petaling Jaya outlet. Cross-reference Selangor public holidays, school breaks, and hourly lunch/dinner rainfall to explain our low-revenue days."

**Build the Full-Stack Application**
> "Using the F&B Location Intelligence skill blueprint in reference 05 and formulas in references 01–04, scaffold the full-stack React + Vite + Tailwind + Express F&B Location & Menu Intelligence app."

---

## Package Structure

```text
fnb-location-intelligence/
├── SKILL.md                                           # Universal Agent Skill (Claude, Claude Code, Codex)
├── CHATGPT_INSTRUCTIONS.md                            # <8,000-char prompt for ChatGPT Custom GPT & Projects
├── README.md                                          # GitHub docs & multi-platform install guide
├── install.sh                                         # Self-install script for Claude Code & Codex
├── LICENSE                                            # MIT License
├── .claude-plugin/
│   ├── plugin.json                                    # Claude Code plugin manifest
│   └── marketplace.json                               # Claude Code marketplace metadata
└── references/
    ├── 01_data_framework_and_sources.md               # 9-Category Malaysia F&B Data Framework & APIs
    ├── 02_population_and_catchment_engine.md          # Building-anchored population, 6-Factor Score & LPI
    ├── 03_menu_ocr_scraping_and_price_matching.md     # Live menu scrapers, OCR & 4-Tier Price Matcher
    ├── 04_diagnostics_pnl_and_revenue_model.md        # Menu Engineering, Weather/Holiday Sales & P&L
    └── 05_app_architecture_and_build_blueprint.md     # Full-stack React + Express architecture & 19 APIs
```
