# Screen inventory — metronome_app v2.0.0+1, iPhone 17 simulator (iOS 26.2), 2026-07-18
| Screen | Reached by | Screenshot | Hierarchy |
|--------|-----------|------------|-----------|
| main | app launch | screens/main.png | hierarchy/main.json |
| song_library | tap "Song Library" (expanding sheet on main) | screens/song_library.png | hierarchy/song_library.json |
| overflow_menu | tap "Show menu" (top-right "...") | screens/overflow_menu.png | hierarchy/overflow_menu.json |

NOT COVERED: Tone Settings / Save New Song / Update Song menu destinations (menu items captured, sub-screens not crawled in this smoke run); back-navigation target of the top-left "Go back" chevron (single-screen app — unclear where it goes); audio playback correctness.
Flow evidence: flows-results.json. Both flows PASSED after two fixes (state pollution between runs; multiline accessibility label needing dotall regex).
