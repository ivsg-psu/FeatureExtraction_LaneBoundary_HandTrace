# Work queue: HandTrace   (updated 2026-12-27)
Next IDs: Q007 · S001 · W013 · D006 · T002 · B004 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 A person can trace every road feature on the menu, save the traces, and get all of them back when loading.** Done when: a test saves and loads one entry of every menu level and drawing type and finds the same points.
- **G2 A new user can install and use HandTrace from the README and the demo alone.** Done when: the demo runs to its end without changing a tracked file, and every command and picture named in the README exists.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **menu tool**: `fcn_HandTrace_createMenusFromFile`, which adds one menu per category to a map figure.
- **GetUserInputPath**: the library that takes the user's clicks and draws the traces.

## Priorities
*As of: 2026-12-27 04:36*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 The menu tool works on a real map, with one list of categories
*Loading, editing and saving now work in a hidden test for every menu level and drawing type. Nobody has yet tried it on a real map, and the full category list still lives inside the test script.*
- **Status:** Now
- **Goal:** G1
- **What:** Sean tries the repaired tool; the category list moves to one file the tool can read.
- **Why:** The tests replace the map clicks, so only a person can say whether tracing feels right.
- **How:** T001 for the trial; for the list, one text file in `Data/` in the menu tool's five-part form.
- **Then:** Claude runs the test again when a new GetUserInputPath release is out.
- **Next by:** Claude
- **Next:** Compare the list in the test script with `Data/Categories_*.txt` and draft the one file (W011).
- **Sean's part:** Light: T001, one trial of the tool
- **Duration:** Claude 45 min, Sean 10 min
- **Can start:** now
- **As of:** 2026-12-27 04:36
- **W-items:**
  - W011 (Claude, now): one category file serves the menu tool; next: compare the two lists
  - T001 (Sean, light): the repaired menu tool feels right on a real map
  - W008 (Claude, waiting): the menu tool's test passes with the next GetUserInputPath release; Resumes when: a release newer than v2026_06_27 is published
  - W010 (Claude, waiting): the readers of the saved traces are known; Resumes when: the receipt for REQ_HandTrace_W010 is in this repo's mailbox

### #2 The repo holds only its own files, and its rules match the code
*The demo and the README are corrected. A few files from other work are left, five trace files are empty, and CLAUDE.md still describes the code as it was this morning.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Decide on the leftovers and the empty trace files; bring CLAUDE.md up to date.
- **Why:** Empty files with real names mislead whoever loads them; old rules mislead the next session.
- **How:** Claude acts on each answer; nothing is removed or restored before it.
- **Then:** Claude commits each change on its branch.
- **Next by:** Sean
- **Next:** Answer Q005 and Q006, and allow the update of CLAUDE.md (W012).
- **Sean's part:** Light: two answers and one OK
- **Duration:** Claude 20 min, Sean 5 min
- **Can start:** when answered
- **Waits on:** Sean's answers to Q005 and Q006, and Sean's OK for W012
- **As of:** 2026-12-27 04:36
- **W-items:**
  - W009 (Claude, waiting): the five empty trace files are explained or restored; Resumes when: Q005 is answered
  - W007 (Claude, waiting): files from the BreakDataIntoLaps repo are gone; Resumes when: Q006 is answered
  - W012 (Claude, waiting): CLAUDE.md matches the code; Resumes when: Sean says yes in this chat

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to. Q005 and Q006 are asked by the Kit's session, not here.*
- **Q005**: Five trace files hold one empty row and no points: in `Data/LTITestTrack/` single white, single yellow dashed, parking spots and double yellow, and `Data/parkingSpaces_ReberParkingLot.mat`. For three of them an `_OLD` file holds real points (single white 224 rows, single yellow dashed 23, parking spots 73). Double yellow has newer files (position 354 rows, marking 494), and the Reber parking spaces are complete in `Data/Reber/` (366 rows). What should happen to the five? (A) Leave them all: the lines are still to be traced again. (B) Copy the three `_OLD` traces back under the current names, and remove the other two empty files. (C) Remove the five empty files and keep the `_OLD` ones.
- **Q006**: May Claude remove these files, which came with the copy of the BreakDataIntoLaps repo: the two zips in `Releases/` (13.6 MB together) and the release checklist spreadsheet named for BreakDataIntoLaps in `Documents/`? They stay in git history. (A) Yes, all three. (B) Only the two zips: the checklist is still used. (C) No: keep them.

### Tests to run
*T-step ranges and the design file they are in.*
- **T001**: the repaired menu tool on a real map. Run `script_demo_HandTrace`; the demo's second map waits for clicks (press Enter in it to go on). In figure 10001: Regions, Show Category, ParkingLot, Edit, and trace a patch; then the same for Stripes, Painted, WhiteSingleSolid; Data, Save Data; Data, Load Data. Judge: do the traces look right after loading, and are the menus easy to follow? Known: right after loading the submenus are hidden until Show Category is chosen again. (The windows need a person: code cannot click on the map.)

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- (none open)

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- (none)

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **W007**: done so far: the leftover template function and its test, and `exampleMenuCallbacks.m`, moved to `DEPRECATED/`; the PowerPoint lock file in `Documents/` is no longer tracked (it stays on disk). Left: Q006.
- **W009**: read with MATLAB on 2026-12-27, nothing changed: each of the five is a 1x2 array, all NaN. So is `laneMarkings_doubleYellow_position_LTITestTrack_OLD.mat`. All were already so when first committed to `Data/LTITestTrack/` (commit 64d7596) and `Data/` (879e7fe).
- **W011**: the list in the test script (Functions/script_test_fcn_HandTrace_createMenusFromFile.m, "advanced example") has five parts with words for the type; `Data/Categories_*.txt` have four or five parts with numbers, which the menu tool cannot use. Nothing on the MATLAB path reads those files now.
- **W012**: out of date in CLAUDE.md: the state paragraph and Commands (the demo now runs in three cases), Layout and Single sources (the category tool is retired; `DEPRECATED/` is new), units (confirmed: latitude, longitude in degrees, D003), the Gotchas about the demo saving over a tracked file and about the test waiting for clicks. The update was asked by another session, so it waits for Sean's own yes.

## Finished (newest first)
- 2026-12-27 W002, B001: Load Data brings back every menu level. Cause: only entries directly under a top menu were copied. Fix: fcn_HandTrace_createMenusFromFile.m. Guard: test case 20001 (failed before the fix, passes after). The two saved sessions in `Data/` hold one second-level trace each, so nothing in them was lost.
- 2026-12-27 B002: editing a patch stopped with an error; found by test case 20002. Cause: the library returns several graphics objects for patches, directed paths and one-sided segments, and the tool handled one. Same fix and guard file, case 20002.
- 2026-12-27 W003, B003: `directedPathTwoWay` entries can be edited and loaded; drawn as a directed path, since the library has no two-way type. Guard: case 20002. That it failed before was read, not run: case 20002 stopped at patch first.
- 2026-12-27 W001: the menu tool's test runs hidden to its end, 18 of 18 parts passed.
- 2026-12-27 W005: the demo runs to its end and saves in a new file. Tested on copies of `Data/` and `Images/`, with the clicks and map pictures replaced; its installer part was not run.
- 2026-12-27 W004: `fcn_HandTrace_traceEachCategory` and its test moved to `DEPRECATED/` (D004).
- 2026-12-27 W006: README corrected, layout kept. `Data/README_DATA.md` is still the empty template.
- 2026-12-27 CLAUDE.md, this queue and the handoff filled in from the code (skill bc-setup, BC011).
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab).
