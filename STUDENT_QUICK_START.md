# Student Quick-Start Guide (Plug & Play in 60 Seconds)

Welcome! This package gives **ChatGPT** or **Claude** the exact Malaysian F&B Location, Catchment Population, Competitor Menu Pricing, and P&L Breakeven brain used in class—no coding required.

---

## Option A: Use in ChatGPT (Works on Free & Plus Accounts!)

### Fastest Way (10 Seconds — Any ChatGPT Account)
1. Open a new chat in **ChatGPT**.
2. Click the **paperclip / +** button and upload **1 file**: `fnb-location-intelligence-chatgpt-pack.md`.
3. Paste this message and press Enter:
   > **"Read the attached F&B Location Intelligence Skill Pack and activate it. Follow all formulas and zero-hallucination rules strictly. Wait for my location or menu question."**
4. Start asking your F&B location, population, or menu pricing questions!

### Permanent Setup (ChatGPT Plus — Projects or Custom GPT)
1. Create a **ChatGPT Project** (or **Explore GPTs → Create → Configure**).
2. Copy everything in `CHATGPT_INSTRUCTIONS.md` and paste it into **Instructions**.
3. Upload `fnb-location-intelligence-chatgpt-pack.md` (or the 5 files inside `references/`) into **Files / Knowledge**.
4. Save—now it stays ready every time you open ChatGPT!

---

## Option B: Use in Claude (1-Click Skill Upload)

### Best Way (Claude.ai Web & Claude Desktop)
1. Keep the downloaded `.zip` file (`fnb-location-intelligence-skill.zip`) as-is (do NOT unzip it).
2. Open **Claude.ai** → **Settings** → **Capabilities** → **Skills** → **Upload Skill**.
3. Select `fnb-location-intelligence-skill.zip` and toggle it **ON**.
4. Start a new chat and ask any F&B location, menu price, or sales question—Claude will use the skill automatically!

### Alternative (Any Claude Chat)
- Just upload `fnb-location-intelligence-chatgpt-pack.md` directly into a Claude chat and paste the same activation message from Option A.

---

## Option C: Use in Claude Code or OpenAI Codex (If Building the App)

If your teacher hosted this skill on GitHub, run **one** command in your terminal:
```bash
npx skills add <TEACHER-GITHUB-USERNAME>/fnb-location-intelligence
```
*(Or download the repo ZIP from GitHub and run `./install.sh` inside the folder.)*

---

## 3 Ready-to-Test Student Prompts

Copy and paste any of these once the skill is loaded:

1. **Test 1 — Site Feasibility & University Catchment Audit**
   > "Audit a ground-floor 1,540 sq ft shoplot near Sunsuria City / Xiamen University Malaysia for a Pork-Free Modern Kopitiam (RM 18 average ticket, RM 8,500 monthly rent, 56 seats). Show the 9-category data check, mega-anchor population breakdown, 6-factor feasibility score, and daily breakeven covers."

2. **Test 2 — Competitor Menu Photo OCR & Price Comparison**
   > *(Upload a photo of your menu + a GrabFood/Foodpanda screenshot of a nearby rival)*
   > "OCR both images into dish-price tables, strip the 25% delivery markup, normalize Set vs. Ala-Carte (+RM 3.00), and tell me which dishes I can safely increase in price."

3. **Test 3 — Build Your Own Version of the App**
   > "Using Mode B of the F&B Location Intelligence skill, generate the full-stack React + Vite + Tailwind + Express app with the 4-tab diagnostics dashboard, deep population engine, and competitor menu price matcher."
