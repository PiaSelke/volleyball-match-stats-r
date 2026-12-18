# Volleyball Match Statistics in R

**Rally-by-rally volleyball analytics built by a coach, for coaching decisions.**
An Excel tracking system plus an R pipeline that turns hand-tracked matches into player statistics, first-ball sideout analysis, and setter decision reports.

**Author: Pia Selke** — volleyball coach and data analyst (B.S. Data Analytics & Applied Computer Science, MBA candidate).

> This repository is a **showcase**: sample data, example output, graphs, terminology, and selected code snippets. The full pipeline and complete dataset are not published. See [LICENSE](LICENSE).

> **Anonymization:** the tracked rallies are real, but all identifying labels are fictional — 15 anonymized player IDs with invented names, invented opponent names, fictional match dates.

## The system at a glance

- **Track** every rally by hand in Excel: serve → reception rating → push direction → set call → hitter → outcome, plus transition play (dig → set → attack). One row per rally; sideout and player tables derive automatically from formulas.
- **Analyse** in R: import all matches, recode set calls, map player IDs, and build season player statistics, sideout breakdowns (rotation, setter, set type, pass quality, push direction, serve type), a setter decision report, a first-ball sideout (FBSO) deep dive, and winning-benchmark logistic models.
- **Decide** with coach-ready PDF/Excel reports: who passes well under pressure, which set choices actually win rallies after a pushed pass, where the setter becomes predictable.

## Sample

- 40 matches tracked (preseason through end of season), team playing a 6–2
- **2,772 first-ball sideout rallies**, 3,213 tracked entry rows including transition
- 15 anonymized players

## What the data shows (examples)

![Sideout win % by reception quality](examples/graphs/sideout-by-pass-quality.svg)

Reception quality is the sideout lever: rallies won rise from **43.4% after a 1-pass to 61.3% after a 3-pass** (n = 752 / 763).

![First-ball attack efficiency by set type](examples/graphs/efficiency-by-set-type.svg)

Middle and right-side tempo sets (32, 6, Z, I) hit **.300+ efficiency**; the high outside ball (72) and out-of-system left (OOSL) are where rallies go to die.

![Where the set goes after a pushed reception](examples/graphs/set-direction-by-push.svg)

Push direction leaks setter intention: after a **right push**, 61.5% of sets go left and only 14.0% right — scoutable. After a left push the distribution is far more balanced.

Full example tables: [season player statistics](examples/season-player-stats.md)

## How it works

1. **Data entry** — Excel workbook per match (`Entry` sheet, one row per rally; `Sideout` and `Player` sheets formula-derived; `Terminology` sheet included). Sample tables for three matches are in [`sample-data/`](sample-data/).
2. **Calculation** — R pipeline (~3,500 lines across three scripts): import/recode, derived player statistics (attack efficiency, KO%, Rec3P, GP%, net points), sideout aggregation, setter decision report, FBSO modelling, win/loss benchmarks. Selected snippets in [`code-snippets/`](code-snippets/).
3. **Visualisation** — formatted Excel/PDF report tables and ggplot2 graphs for coaches and players.

## Terminology

Every code and abbreviation — reception scale, set calls, push direction, FBSO vs. sideout outcomes, KO/BP, Rec3P, GP% — is explained in **[docs/terminology.md](docs/terminology.md)**.

## Repository layout

```
docs/terminology.md        explanation, codes and abbreviations
examples/                  season statistics tables + graphs
sample-data/               roster + 3 sample matches (entry/sideout/player tables)
code-snippets/             selected R code (import, derived stats, decision report, FBSO)
```

## About the author

Volleyball has been my life for over a decade — player (5 years as a college starter, team captain), now coach — and statistics is how I make coaching decisions better: scouting, serve-receive systems, setter choices, player development. This project is where the two meet.
