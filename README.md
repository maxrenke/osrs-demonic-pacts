# OSRS Demonic Pacts League — Personal Compendium

A single-file interactive tracker and compendium for the **Demonic Pacts League (Leagues 6)**, launching April 15, 2026.

Built with vanilla HTML/CSS/JS — no build system, no dependencies. Everything lives in `index.html`.

## Features

- **Task Tracker** — 272 Raging Echoes tasks with sortable table, area/difficulty filters, search, live completion % from the wiki, and LP counter with relic tier timeline
- **Relic Planner** — select your relics and see cumulative bonuses
- **Region Selector** — track which regions you've unlocked; tasks auto-lock/soft-lock based on regions
- **Route Planner** — ordered step-by-step checklist with bulk import/export, cross-linked to Task Tracker
- **Rewards** — trophy tracker, LP counter, rewards shop with purchase tracking
- **WikiSync** — sync character levels, quests, and collection log from the OSRS wiki
- **Theorycrafting** — community route notes
- **Skills Guide, Bosses & Drops, Quests, Notes, Links**

Progress is saved to `localStorage` — nothing leaves your browser.

---

## How to Serve

### Option 1 — npx (quickest, no install)

```bash
npx serve -l 3456 -s .
```

Then open [http://localhost:3456](http://localhost:3456).

### Option 2 — Python (built into every OS)

```bash
# Python 3
python -m http.server 3456

# Python 2
python -m SimpleHTTPServer 3456
```

Then open [http://localhost:3456](http://localhost:3456).

### Option 3 — Docker

```bash
docker build -t osrs-demonic-pacts .
docker run -p 3456:80 osrs-demonic-pacts
```

Then open [http://localhost:3456](http://localhost:3456).

### Option 4 — Docker Compose

```bash
docker compose up
```

Then open [http://localhost:3456](http://localhost:3456).

---

## Updating for Demonic Pacts

When official DPL data is released (around April 15, 2026), update these constants near the top of `index.html`:

| Constant | What to change |
|---|---|
| `TASKS_DATASET` | `'raging_echoes'` → `'demonic_pacts'` |
| `DEFAULT_TASKS` | Replace with DPL task list from the wiki |
| `TASK_POINTS` | Update easy/medium/hard/elite/master point values |
| `RELIC_TIERS` | Update tier point thresholds and relic names |
| `TROPHY_TIERS` | Update trophy point thresholds |

The wiki tasks page to scrape completion % from: `https://oldschool.runescape.wiki/w/Demonic_Pacts_League/Tasks`
(update the URL in `refreshCompletionPct()`)
