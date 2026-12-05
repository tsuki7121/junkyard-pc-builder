# Junkyard PC Builder — 《垃圾佬的装机日常》

A portrait-mode casual management game about running a second-hand PC shop:
scour flea markets for used parts, haggle with sellers, repair and clean what
you buy, assemble complete builds, and sell them to walk-in customers before
rent day comes.

**Status:** v1.0.6, in final polish, preparing for release on TapTap
(China's indie-friendly mobile game platform).

![Market background art](media/market-background.jpg)

## Gameplay loop

- **Source** — browse flea-market stalls, scrap yards and used-parts channels;
  every part rolls its own condition, authenticity and hidden faults
- **Haggle** — negotiate prices against seller personalities and daily market
  rumors that move part prices up and down
- **Repair** — diagnose faulty parts on the workbench, clean, test and refurbish
- **Assemble** — build complete PCs from mixed-era parts; compatibility,
  power budget and part synergy all feed a valuation model
- **Sell** — price finished builds for walk-in customers with different
  budgets and tastes; shop level, rent and action points drive the day cycle

## Tech

- **Engine:** UrhoX (TapTap "Campfire" mini-game runtime)
- **Language:** Lua — game logic lives in a single 7,000-line `main.lua`
  by design, with data tables (hardware catalog, event pool, rumors)
  split into separate modules
- **Target:** 1080×1920 portrait, touch-first UI, pixel-art direction

## About this repository

This is a **showcase repository** for portfolio review. The full game source
is not public ahead of launch. Included here:

- `excerpts/hardware-catalog.lua` — the hardware data design: real-world
  CPU/GPU/part generations mapped into game tiers and eras
- `excerpts/event-pool.lua` — the random event pool that drives daily
  market stories
- `excerpts/valuation-system.lua` — an excerpt of the part-scoring and
  whole-build valuation logic from `main.lua`
- `media/` — in-game background and workbench art

## Developer

Solo indie project by **Tsuki** — design, tuning and production, built
with an AI-assisted workflow. Also by the same developer:
[CyberYard](https://github.com/tsuki7121/cyberyard), a multi-resident
AI companion house where several language models live independent,
persistent lives on a small home server.
