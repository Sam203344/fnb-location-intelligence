# F&B Location & Menu Intelligence Skill (v2.0 — Public Edition)

A **location-agnostic, user-data-driven** AI Skill for **ChatGPT**, **Claude** (Claude.ai, Claude Desktop, Claude Code), and **OpenAI Codex**. It packages the complete analytical **logic, formulas, 6-factor scoring system, risk ceilings, 4-tier dish matcher, menu engineering matrix, sales attribution engine, and P&L breakeven simulator**—with **zero hardcoded cities, institutions, prices, or regional data**.

Users download it, **key in their own data** (for any city, country, or currency), and immediately apply the exact same professional F&B methodology.

> **Fastest Plug & Play (Zero Coding)**
> - **ChatGPT (Free or Plus)**: Upload the single file **`fnb-location-intelligence-chatgpt-pack.md`**, paste the activation prompt, and enter your own site/menu/financial data.
> - **Claude.ai / Claude Desktop**: Upload **`fnb-location-intelligence-skill.zip`** under **Settings → Capabilities → Skills → Upload Skill**.
> - See **[STUDENT_QUICK_START.md](./STUDENT_QUICK_START.md)** for the blank plug-in template users can copy and fill out.

---

## Core Design: Logic Included, Data Supplied by You

Unlike static market reports, this skill **never hardcodes**:
- No preset countries, cities, districts, stations, universities, or hospitals
- No hardcoded median incomes, occupancy rates, or census densities
- No hardcoded rental prices, holiday dates, or competitor menu prices

Instead, it provides the **complete deterministic engine**:
1. **9-Category F&B Data Framework** (`references/01`): Structured intake worksheet, live source types, and anti-hallucination verification rules.
2. **Deep Building-Anchored Population & 6-Factor Scoring Engine** (`references/02`): Blending equations, occupancy/WFH adjustments, `0–100` weighted scoring (`F1–F6`), hard spatial/cultural risk ceilings, continuous `LPI`, 7 area archetypes, and 3-tier rent benchmark ratios.
3. **Competitor Menu OCR & 4-Tier Cross-Menu Price Matching** (`references/03`): Brand normalization logic, directory/delivery scraping architecture, multimodal photo/screenshot OCR rules, channel markup stripping, set-vs-ala-carte normalization, and `±5%` value/repricing math.
4. **Menu Engineering, Weather/Holiday Sales Attribution & P&L Breakeven** (`references/04`): Item-level demand/price-fit/COGS matrix, hourly meal-window rainfall + holiday + disruption join logic, 5-year saturation forecast, breakeven covers, and `3×3` sensitivity matrix.
5. **Full-Stack App Architecture Blueprint** (`references/05`): Complete React + Vite + Tailwind + Express (`server.ts`) design, 19 configurable `/api/*` endpoint contracts, TypeScript schemas, and clean 4-tab SaaS layout.

---

## Install from GitHub

Replace `<OWNER>/<REPO>` with the GitHub repository URL:

### Universal CLI (Claude Code, Codex, Cursor, Windsurf)
```bash
npx skills add <OWNER>/<REPO>
```

### One-Line Shell Installer
```bash
curl -fsSL https://raw.githubusercontent.com/<OWNER>/<REPO>/main/install.sh | bash -s -- --repo https://github.com/<OWNER>/<REPO>.git
```

### Manual Clone
```bash
# Claude Code
git clone https://github.com/<OWNER>/<REPO>.git ~/.claude/skills/fnb-location-intelligence

# OpenAI Codex
git clone https://github.com/<OWNER>/<REPO>.git ~/.agents/skills/fnb-location-intelligence
```

### Claude.ai Web / Desktop
Download the `.zip` (keep it zipped) → **Settings → Capabilities → Skills → Upload Skill**.

### ChatGPT Free / Plus / Custom GPT / Projects
- **Fastest (any ChatGPT chat)**: Upload `fnb-location-intelligence-chatgpt-pack.md` and ask it to activate the skill.
- **Custom GPT / Projects**: Paste `CHATGPT_INSTRUCTIONS.md` into **Instructions** and upload all 5 files from `references/` (or the single `.md` pack) into **Knowledge / Files**.

---

## Package Structure

```text
fnb-location-intelligence/
├── SKILL.md                                           # Universal Agent Skill (v2.0 Public)
├── CHATGPT_INSTRUCTIONS.md                            # <8,000-char ChatGPT system prompt
├── fnb-location-intelligence-chatgpt-pack.md          # Single all-in-one upload file
├── STUDENT_QUICK_START.md                             # Blank data-entry template + quick guide
├── README.md                                          # Documentation & GitHub install guide
├── install.sh                                         # Self-install script (Claude Code & Codex)
├── LICENSE                                            # MIT License
├── .claude-plugin/
│   ├── plugin.json                                    # Claude Code plugin manifest
│   └── marketplace.json                               # Claude Code marketplace metadata
└── references/
    ├── 01_data_framework_and_sources.md               # 9-Category Framework & Blank Input Sheet
    ├── 02_population_and_catchment_engine.md          # Population, 6-Factor Score, Ceilings & LPI
    ├── 03_menu_ocr_scraping_and_price_matching.md     # Scraping Architecture, OCR & 4-Tier Matcher
    ├── 04_diagnostics_pnl_and_revenue_model.md        # Menu Matrix, Sales Attribution & P&L Math
    └── 05_app_architecture_and_build_blueprint.md     # Full-Stack Configurable App Blueprint
```
