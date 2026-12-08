# UX/UI Audit — metronome_app v2.0.0+1 (iOS simulator, iPhone 17 / iOS 26.2) — 2026-07-18

## Executive Summary
**Release verdict: NOT READY** (1 open severity-4).
15 findings (1 sev-4, 7 sev-3, 4 sev-2, 3 sev-1) across 3 screens; task success rate 100% (2/2 flows).
The three most important issues: (1) two overflow-menu items are literally invisible — the popup falls back to Material's light theme (cream #FAEBE0) while text uses dark-theme tokens (1.01:1 contrast); (2) the layout collapses when the Song Library sheet opens — the tempo dial paints over neighboring controls; (3) the app restores transient UI (open menu) across cold starts, landing users on an overlay instead of the idle screen.

## Background & Objectives
First automated audit of metronome_app (smoke run of the `app-audit` skill). Driven via Maestro CLI on the iOS simulator; scope: all reachable screens, both key flows, five audit dimensions (Nielsen heuristics, UX laws, visual design, design-system consistency, flows & states).

## Methodology
- **Crawl**: 3 distinct screens captured (main, song_library sheet, overflow_menu) — screenshots + view hierarchies in `screens/` and `hierarchy/`; inventory in `screens.md`.
- **Flow suite**: 2 Maestro flows in `.maestro/` (main→library; overflow menu open/dismiss), results in `flows-results.json`.
- **Deterministic measurements**: `measurements.json` (tap targets vs 44pt, group counts vs 7±2, edge alignment, WCAG contrast estimates).
- **Five parallel audit agents**, one per dimension, each restricted to its criteria file; 36 raw findings deduplicated to 15.
- **NOT COVERED**: Tone Settings screen, Save/Update Song destinations, "Go back" chevron behavior, audio correctness, loading/error/success states (no latency or failure paths observable offline), Android.

## Metrics
| Metric | Value | Previous | Δ |
|---|---|---|---|
| Task success rate | 100% (2/2 flows) | — | first run |
| Avg steps per flow | 6.5 | — | — |
| Avg flow duration | 18.5 s | — | — |
| Findings by severity (4/3/2/1) | 1 / 7 / 4 / 3 | — | — |
| Defect density | 5.0 findings/screen | — | — |

**HEART**: Task Success measured above. Happiness proxy: 8 findings sev≥3 (high friction). Adoption risk: primary CTA dead-ends in "coming soon" (F-006). Retention risk: state restoration bug (F-007). No analytics instrumentation detected — see Recommendations.

## Key Findings
Full detail with evidence chains in `findings.json`. Severity 4→1:

- **F-001 · sev 4 · DS-A11Y-1** (+H6, VD-TYPE-3, IXD-VIS) · overflow_menu — "Save New Song"/"Update Song" labels invisible: dark-theme text #EDEDED on cream #FAEBE0 = **1.01:1** (min 4.5:1). `screens/overflow_menu.png`
- **F-002 · sev 3 · DS-COL-1** (+VD-COL-3, IXD-CONS, H4) · overflow_menu — popup is a default light-Material surface (#FAEBE0), the only light surface in a dark-only token set; root cause of F-001.
- **F-003 · sev 3 · DS-SPACE-1** (+VD-RESP-1, IXD-CONS, H8, ST-IDLE) · song_library — tempo dial overlaps beat card and tempo buttons; stray tick labels (450/151/1/30) float over unrelated UI.
- **F-004 · sev 3 · H1** (+LAW-FITTS-1, VD-RESP-1) · main — 4th beat dot clipped to 20pt half-circle behind "+"; meter reads ambiguously.
- **F-005 · sev 3 · NAV-3** (+H4, LAW-JAKOB-1) · main — "Go back" chevron on the root screen with nowhere to go back to.
- **F-006 · sev 3 · ST-EMPTY** (+H8) · song_library — primary CTA opens a "coming soon" placeholder with zero actions.
- **F-007 · sev 3 · FLOW-3** · main — transient UI (open menu) restored across cold starts; both audit flows failed until forced `stopApp:true`.
- **F-008 · sev 3 · H6** (+IXD-VIS, VD-TYPE-3) · main — tempo-step buttons show only faint chevrons (1.26–1.29:1); ±1/±5/±10 mapping is invisible to sighted users.
- **F-009 · sev 2 · LAW-FITTS-1** (+H3, DS-A11Y-1) — undersized targets: Show menu 38×38, Close 32×32 (contrast 1.19), Show Setlists 105×30 (min 44pt).
- **F-010 · sev 2 · VD-TYPE-3** · main — beat +/- glyphs 1.24–1.52:1; enabled vs disabled indistinguishable.
- **F-011 · sev 2 · VD-TYPE-3** · song_library — empty-state copy 1.75–2.56:1.
- **F-012 · sev 2 · NAV-5** · overflow_menu — 2 of 3 menu items disabled with no explanation.
- **F-013 · sev 1 · H4** (+FLOW-1) — duplicated accessibility labels; VoiceOver reads controls twice.
- **F-014 · sev 1 · VD-HIER-2** — 2–3px margin near-misses across screens; no single margin constant.
- **F-015 · sev 1 · LAW-MILLER-1** · song_library — 16 simultaneous active items, no scrim over background controls.

## Recommendations
1. **Before release (sev 4/3)**: add `popupMenuTheme` to MonoPulseTheme (fixes F-001+F-002 together); constrain the dial when the sheet opens (F-003); fix the beat-row layout (F-004); remove the root back chevron (F-005); hide or finish the Song Library (F-006, F-012); stop restoring transient overlays (F-007); label tempo buttons ±1/±5/±10 (F-008).
2. **Design-system debt batch**: 44pt hit-area constraints (F-009), contrast tokens for icons/empty states (F-010, F-011), one page-margin constant (F-014), single Semantics labels (F-013).
3. **Instrumentation (HEART)**: add analytics events for session start, play/stop, tempo change, library open — prerequisites for Engagement/Adoption/Retention measurement.

## Appendix
- Screen inventory: `screens.md`
- Flow results: `flows-results.json` — both flows PASSED (25s/6 steps; 12s/7 steps)
- Numeric measurements: `measurements.json` (63 flags)
- Per-dimension raw findings: `subagent-findings/*.json` (36 total before dedup)
