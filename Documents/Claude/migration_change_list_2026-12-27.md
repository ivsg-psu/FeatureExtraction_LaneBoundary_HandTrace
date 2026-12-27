# HandTrace: change list for the move to template v1.10

*W013, 2026-12-27 04:46 ET, drafted by Claude. Approved 2026-12-27 about 5:00 AM (D009). Done the same morning, except item 12 (CLAUDE.md) and the install of section 4, which wait for Sean (Q009). What was built differently is in work_queue.md, Item notes, W013. The text below is the list as it was approved. Target: `Templates_2026_12_24b`, template v1.10.*

## 1. What was found

HandTrace is older than template v1.0: its main demo has the 2025 install code, no release line, no `DemoScripts/` folder, no demo menu. So every template step from v1.0 to v1.10 applies.

What does not change: the name, the inputs and the results of `fcn_HandTrace_createMenusFromFile`, the form of the saved files, and `Data/MenuCategories.txt`. No file is removed.

## 2. The demos (the part to judge)

The template's demos play as panels in one figure that a reader steps through; nothing in them waits for clicks. HandTrace is a tool a person clicks in. Proposed:

| Demo | Shows | Form |
|---|---|---|
| 1 `script_demo_HandTrace_laneMarkings` | the 14 kinds of lane marking, one picture per step | standard panels |
| 2 `script_demo_HandTrace_savedTraces` | the traces in `Data/`, drawn step by step on the map: test track, then the Reber lot | standard panels, with a map |
| 3 `script_demo_HandTrace_traceWithMenus` | how to trace with the menus: choose, click, save, load, on points prepared in advance | standard panels; **when they are closed, the live map opens** with the full menus, to try it |
| 4 `script_demo_HandTrace_traceLines` | the tracing of one set of lines, as in the demo's case 2 today; saves a new file | **live, no panels**: a working tool more than a demo |

Weak point: 3 and 4 depart from the template's rule that a demo plays without clicks. In a hidden run (`matlab -batch`) both skip the live part and say so, so they can still be tested.

## 3. The changes

MUST = required by the lab's rules; SHOULD = preferred.

| # | File | Change | Why |
|---|---|---|---|
| 1 | `script_demo_HandTrace.m` | New layout: "EDIT HERE" settings, the `IVSG BOOTSTRAP v1.8` block copied as it is, release line v1.10, demo menu. The three cases of today move to `DemoScripts/`. The test track origin and the map shifts stay switched on | MUST; v1.0 to v1.8 |
| 2 | `dependencies.json` | List GetUserInputPath and PlotRoad, the two libraries the code calls. BreakDataIntoLaps and DebugTools come off (no code calls them now). PathClassLibrary stays only if the install shows that GetUserInputPath does not bring it. RepoCensus wrote this file, so it is told | v1.3, v1.8 |
| 3 | `Installer/` | The copy from the Templates repo | MUST; v1.8, v1.9 |
| 4 | `Functions/` | Add `fcn_HandTrace_demoPanels`, `_demoMenu`, `_demoIcon` with their tests, copied from the Templates repo and renamed | v1.6 to v1.10 |
| 5 | `DemoScripts/` | The four demos of section 2 | v1.4, v1.6, v1.7 |
| 6 | `Documents/` | One explanation file per demo, with a picture in `Images/` | v1.6 |
| 7 | `fcn_HandTrace_createMenusFromFile.m` | Standard header, input checks and debug section; every plotting call names its axes (today it uses "the current axes" in 9 places, so a click in another figure could send a save or a load to the wrong map) | MUST; v1.5, v1.6 |
| 8 | its test script | Standard sections; the commented-out laps code taken out; checks look in the case's own figure | MUST; v1.4 |
| 9 | `.gitignore` | Add `Data/answersSoFar_*.mat` (the menu's memory) | v1.4 |
| 10 | `README.md` | Install steps, folders, dependencies, functions and "Release notes" brought up to date; its own layout stays | v1.3 to v1.10 |
| 11 | `Data/README_DATA.md`, `Images/README_IMAGES.md` | The first is still the empty template: say what the data is. The second is new | v1.0, v1.6 |
| 12 | `CLAUDE.md` | Brought up to date with the code after the repairs and this migration (W012) | the kit's rule |

`Images/YellowMarkingTypes.png` is used by nothing found; it is left where it is.

## 4. What needs the internet

To test the new install code, it must run once. It asks GitHub for the latest releases of DebugTools, GetUserInputPath, PlotRoad and the libraries they list, downloads those that are newer into `Utilities/` (git-ignored), and deletes the older copies there. Demos 2 to 4 also fetch map pictures when a person runs them; Claude's hidden tests do not.

## 5. What could go wrong

- **Newer libraries.** The tests pass with PlotRoad v2026_02_23 and GetUserInputPath v2026_06_27. Newer releases may behave differently. Shown by: the hidden tests, run again right after the install.
- **Maps inside panels.** The template's own examples use no map. Shown by: a small test of one map panel, before demo 2 is written.
- **Demo 3's live part.** Whether it feels right only a person can say: T001, once, on the final form.

## 6. Order of work

1. Items 1 to 4 and 9, then the install, then the existing tests.
2. Items 7 and 8, then the tests again.
3. Items 5 and 6, one demo at a time.
4. Items 10 to 12, then T001.
