# Work queue: HandTrace   (updated 2026-12-27)
Next IDs: Q010 · S001 · W014 · D010 · T002 · B005 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 A person can trace every road feature on the menu, save the traces, and get all of them back when loading.** Done when: a test saves and loads one entry of every menu level and drawing type and finds the same points.
- **G2 A new user can install and use HandTrace from the README and the demo alone.** Done when: the demo runs to its end without changing a tracked file, and every command and picture named in the README exists.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **menu tool**: `fcn_HandTrace_createMenusFromFile`, which adds one menu per category to a map figure.
- **feature list**: `Data/MenuCategories.txt`, the one list of road features the menu tool, the demos and the tests read.
- **live tools**: `script_demo_HandTrace_traceOnMap` and `script_demo_HandTrace_traceLines`, which wait for clicks on a map; the three demos in the menu play by themselves.
- **GetUserInputPath**: the library that takes the user's clicks and draws the traces.

## Priorities
*As of: 2026-12-27 05:22*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 The repo follows the lab's template v1.10, and its rules match the code
*The new main demo, demo menu, three demos, tests and documents are built and pass hidden tests. The real installer has not run yet, and CLAUDE.md still describes the code as it was before the repairs.*
- **Status:** Waiting
- **Goal:** G2
- **What:** One real install with the newest libraries, the tests once more, and CLAUDE.md up to date.
- **Why:** A new user gets the newest libraries, and HandTrace has only been tested with older ones.
- **How:** Run the main demo once hidden, then the tests; then the places listed under W012.
- **Then:** T001, then a merge request.
- **Next by:** Sean
- **Next:** Answer Q009.
- **Sean's part:** Light: one answer
- **Duration:** Claude 20 min, Sean 1 min
- **Can start:** when Q009 is answered
- **Waits on:** Sean's answer to Q009, in this repo's own chat
- **As of:** 2026-12-27 05:22
- **W-items:**
  - W013 (Claude, waiting): the move to template v1.10 is tested with a real install; Resumes when: Q009 is answered
  - W012 (Claude, waiting): CLAUDE.md matches the code; Resumes when: Q009 is answered

### #2 The menu tool works on a real map
*Loading, editing and saving work in a hidden test for every menu level and drawing type. Nobody has yet tried it on a real map.*
- **Status:** Now
- **Goal:** G1
- **What:** Sean tries the demos and the repaired tool; Claude tests it again when the click library has a new release.
- **Why:** The tests replace the map clicks, so only a person can say whether tracing feels right.
- **How:** T001 for the trial; the hidden test for the new release.
- **Then:** A merge into `main`, which still has the fault that loses traces when loading.
- **Next by:** Sean
- **Next:** Do T001, best after Q009, so that the newest libraries are in place.
- **Sean's part:** Light: T001, about 5 minutes
- **Duration:** Claude 15 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-27 05:22
- **W-items:**
  - T001 (Sean, light): the demos and the live tracing feel right
  - W008 (Claude, waiting): the menu tool's test passes with the next GetUserInputPath release; Resumes when: a release newer than v2026_06_27 is published
  - W010 (Claude, waiting): the readers of the saved traces are known; Resumes when: the receipt for REQ_HandTrace_W010 is in this repo's mailbox

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q009** (asked in this repo's chat; the open rest of Q008): May Claude run HandTrace's installer once, and update CLAUDE.md? The installer downloads the newest releases of DebugTools, GetUserInputPath, PathClassLibrary and PlotRoad from the lab's GitHub into the git-ignored `Utilities/`, and deletes the older copies there. The update of CLAUDE.md makes the project's rules match the repaired code (W012). (A) Yes, both. (B) Only CLAUDE.md: Sean runs the installer, by running `script_demo_HandTrace`. (C) Neither for now.

### Tests to run
*T-step ranges and the design file they are in.*
- **T001** (5 minutes): do the demos and the live tracing feel right? In MATLAB, in the repo folder, run `script_demo_HandTrace`; a menu of three demos opens.
  - Watch demo 2 and demo 3. Judge: are the satellite maps clear, can the colored lines be told apart, and is the parking lot of demo 3 filled in panel 5? (Hidden runs draw neither maps nor fills.)
  - Close the menu, then run `script_demo_HandTrace_traceOnMap`. Trace Regions, Paved, ParkingLot as demo 3 showed; then Data, Save Data; then Data, Load Data with that file. Judge: does the trace look the same after loading? (Known: after loading, the submenus are hidden until Show Category is chosen again.)

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- (none open)

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- (none)

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **W012**: out of date in CLAUDE.md: the state paragraph, Commands (demo menu, demos, live tools), Layout (`DemoScripts/`, `Data/MenuCategories.txt`, `DEPRECATED/`; no `Releases/`, no `exampleMenuCallbacks.m` in the root), Single sources (one feature list; `dependencies.json`), units (confirmed: latitude, longitude in degrees, D003), Related repos, and the Gotchas about the demo saving over a tracked file and about the retired tool's test. The update was asked by another session, so it waits for Sean's own yes.
- **W013**: done as in migration_change_list_2026-12-27.md, with these differences: the live map is not opened by demo 3, but by a script of its own, and neither live tool is in the demo menu, since the template's demos play by themselves (D009); PathClassLibrary stays in dependencies.json, since GetUserInputPath calls it and its installed release lists no dependencies of its own. Not done: item 12 (CLAUDE.md) and the install of section 4.

## Finished (newest first)
- 2026-12-27 B004: Edit, Save Data and Load Data used the current figure, so with a second map open a trace was drawn in it. Found by reading, then shown by test case 20004 (failed before the fix, passes after). Fix: the tool finds the map of the figure whose menu was clicked.
- 2026-12-27 `Regions_Paved_Intersection` added to the feature list, now 352 features (D008). Guard: test cases 10003 and 20003. Checked the same hour: no branch on GitHub holds work that `main` lacks, except this session's own.
- 2026-12-27 W011: one feature list, `Data/MenuCategories.txt`, moved out of the test script (374 lines, 23 of them repeated, so 351). The older lists are in `DEPRECATED/Categories/`; compared by the last part of each name, only "Intersection" was missing, and the others were renamed (such as the sign numbers). Guard: test case 20003.
- 2026-12-27 W009: the five trace files that held only one empty row are removed (D006). Single white, single yellow dashed and parking spots are read from their `_OLD` files. `laneMarkings_doubleYellow_position_LTITestTrack_OLD.mat` is also one empty row; it stays, as D006 says.
- 2026-12-27 W007: files from other work are gone or in `DEPRECATED/` (the two zips and the checklist removed, D007).
- 2026-12-27 W002, B001: Load Data brings back every menu level. Cause: only entries directly under a top menu were copied. Fix: fcn_HandTrace_createMenusFromFile.m. Guard: test case 20001 (failed before the fix, passes after). The two saved sessions in `Data/` hold one second-level trace each, so nothing in them was lost.
- 2026-12-27 B002: editing a patch stopped with an error; found by test case 20002. Cause: the library returns several graphics objects for patches, directed paths and one-sided segments, and the tool handled one. Same fix and guard file, case 20002.
- 2026-12-27 W003, B003: `directedPathTwoWay` entries can be edited and loaded; drawn as a directed path, since the library has no two-way type. Guard: case 20002. That it failed before was read, not run: case 20002 stopped at patch first.
- 2026-12-27 W001: the menu tool's test runs hidden to its end.
- 2026-12-27 W005: the demo runs to its end and saves in a new file (since replaced by the template's demo menu, W013).
- 2026-12-27 W004: `fcn_HandTrace_traceEachCategory` and its test moved to `DEPRECATED/` (D004).
- 2026-12-27 W006: README corrected, layout kept.
- 2026-12-27 CLAUDE.md, this queue and the handoff filled in from the code (skill bc-setup, BC011).
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab).
