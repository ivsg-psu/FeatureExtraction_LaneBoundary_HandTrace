# Work queue: HandTrace   (updated 2026-12-27)
Next IDs: Q009 · S001 · W014 · D008 · T002 · B004 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 A person can trace every road feature on the menu, save the traces, and get all of them back when loading.** Done when: a test saves and loads one entry of every menu level and drawing type and finds the same points.
- **G2 A new user can install and use HandTrace from the README and the demo alone.** Done when: the demo runs to its end without changing a tracked file, and every command and picture named in the README exists.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **menu tool**: `fcn_HandTrace_createMenusFromFile`, which adds one menu per category to a map figure.
- **feature list**: `Data/MenuCategories.txt`, the one list of road features the menu tool, the demo and the tests read.
- **GetUserInputPath**: the library that takes the user's clicks and draws the traces.

## Priorities
*As of: 2026-12-27 04:46*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 The menu tool works on a real map
*Loading, editing and saving work in a hidden test for every menu level and drawing type, and one feature list serves the tool. Nobody has yet tried it on a real map.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Sean tries the repaired tool; Claude tests it again when the click library has a new release.
- **Why:** The tests replace the map clicks, so only a person can say whether tracing feels right.
- **How:** T001 for the trial; the hidden test for the new release.
- **Then:** A merge into `main`, which still has the fault that loses traces when loading.
- **Next by:** Claude
- **Next:** Rewrite T001 for the new demo form, once card #2 is done.
- **Sean's part:** Light: T001, about 5 minutes
- **Duration:** Claude 15 min, Sean 5 min
- **Can start:** when the demos have their final form
- **Waits on:** the new demos (card #2), so that Sean tries the final form once
- **As of:** 2026-12-27 04:46
- **W-items:**
  - T001 (Sean, light): the repaired menu tool feels right on a real map
  - W008 (Claude, waiting): the menu tool's test passes with the next GetUserInputPath release; Resumes when: a release newer than v2026_06_27 is published
  - W010 (Claude, waiting): the readers of the saved traces are known; Resumes when: the receipt for REQ_HandTrace_W010 is in this repo's mailbox

### #2 The repo follows the lab's template v1.10, and its rules match the code
*HandTrace is older than the first template. The change list is written; no code is changed for it yet. CLAUDE.md still describes the code as it was before the repairs.*
- **Status:** Waiting
- **Goal:** G2
- **What:** New main demo with the standard install code and demo menu, four demo scripts, standard headers and tests, README and CLAUDE.md up to date.
- **Why:** A repo that is not on the current template counts as having known issues, and is not released.
- **How:** Step by step as in Documents/Claude/migration_change_list_2026-12-27.md, with the tests run after each step.
- **Then:** T001, then a merge request.
- **Next by:** Sean
- **Next:** Answer Q008: approve the change list.
- **Sean's part:** Light: reads a two-page list, one answer
- **Duration:** Claude 90 min, Sean 5 min
- **Can start:** when Q008 is answered
- **Waits on:** Sean's answer to Q008, in this repo's own chat
- **As of:** 2026-12-27 04:46
- **W-items:**
  - W013 (Claude, waiting): the repo follows template v1.10; Resumes when: Q008 is answered
  - W012 (Claude, waiting): CLAUDE.md matches the code; Resumes when: Q008 is answered (it is item 12 of the list)

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to. Q007 is asked by the Kit's session, not here.*
- **Q007**: The older category lists of HandTrace had a region called "Intersection"; the menu tool's list, `Data/MenuCategories.txt`, has none. Should it be added? (A) Yes: Claude adds `Regions_Paved_Intersection`, a patch, next to the parking lot. (B) No: intersections are not traced as regions.

- **Q008** (asked in this repo's chat): May Claude move HandTrace to the lab's template v1.10 as listed in `Documents/Claude/migration_change_list_2026-12-27.md`? It includes the update of CLAUDE.md and one download of the latest library releases into the git-ignored `Utilities/`, where older copies are replaced. (A) Yes, the whole list, with the four demos as proposed: two standard ones, one that ends in a live map, one live tracing tool. (B) Yes, but standard demos only: no live map from the menu; tracing stays a script run by name. (C) Not now.

### Tests to run
*T-step ranges and the design file they are in. T001 is on hold until the demos have their final form (W013); it will be rewritten then.*
- **T001** (5 minutes): does tracing with the menus feel right? In MATLAB, in the repo folder, run `script_demo_HandTrace`. When figure 10002 waits, press Enter in it. Then, in figure 10001:
  - Menu Regions, Show Category; Regions, Paved, Show Category; Regions, Paved, ParkingLot, Edit. Click four corners, press Enter.
  - Menu Data, Save Data; then Data, Load Data, and pick the file just saved.
  - Judge: does the patch look the same after loading? Are the menus easy to follow? (Known: after loading, the submenus are hidden until Show Category is chosen again.)

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- (none open)

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- (none)

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **W012**: out of date in CLAUDE.md: the state paragraph and Commands (the demo now runs in three cases; the README names the right script), Layout (`Data/MenuCategories.txt`, `DEPRECATED/`; no `Releases/`, no `exampleMenuCallbacks.m` in the root), Single sources (one feature list), units (confirmed: latitude, longitude in degrees, D003), the Gotchas about the demo saving over a tracked file and about the retired tool's test. The update was asked by another session, so it waits for Sean's own yes.

## Finished (newest first)
- 2026-12-27 W011: one feature list, `Data/MenuCategories.txt`, moved out of the test script (374 lines, 23 of them repeated, so 351). The older lists are in `DEPRECATED/Categories/`; compared by the last part of each name, only "Intersection" is missing (Q007), and the others were renamed (such as the sign numbers). Guard: test case 20003.
- 2026-12-27 W009: the five trace files that held only one empty row are removed (D006). The demo now starts single white, single yellow dashed and parking spots from their `_OLD` files. `laneMarkings_doubleYellow_position_LTITestTrack_OLD.mat` is also one empty row; it stays, as D006 says.
- 2026-12-27 W007: files from other work are gone or in `DEPRECATED/` (the two zips and the checklist removed, D007).
- 2026-12-27 W002, B001: Load Data brings back every menu level. Cause: only entries directly under a top menu were copied. Fix: fcn_HandTrace_createMenusFromFile.m. Guard: test case 20001 (failed before the fix, passes after). The two saved sessions in `Data/` hold one second-level trace each, so nothing in them was lost.
- 2026-12-27 B002: editing a patch stopped with an error; found by test case 20002. Cause: the library returns several graphics objects for patches, directed paths and one-sided segments, and the tool handled one. Same fix and guard file, case 20002.
- 2026-12-27 W003, B003: `directedPathTwoWay` entries can be edited and loaded; drawn as a directed path, since the library has no two-way type. Guard: case 20002. That it failed before was read, not run: case 20002 stopped at patch first.
- 2026-12-27 W001: the menu tool's test runs hidden to its end, 18 of 18 parts passed.
- 2026-12-27 W005: the demo runs to its end and saves in a new file. Tested on copies of `Data/` and `Images/`, with the clicks and map pictures replaced; its installer part was not run.
- 2026-12-27 W004: `fcn_HandTrace_traceEachCategory` and its test moved to `DEPRECATED/` (D004).
- 2026-12-27 W006: README corrected, layout kept. `Data/README_DATA.md` is still the empty template.
- 2026-12-27 CLAUDE.md, this queue and the handoff filled in from the code (skill bc-setup, BC011).
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab).
