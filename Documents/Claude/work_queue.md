# Work queue: HandTrace   (updated 2027-01-02)
Next IDs: Q038 · S001 · W033 · D028 · T003 · B020 · L002 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 A person can trace every road feature on the menu, save the traces, and get all of them back when loading.** Done when: a test saves and loads one entry of every menu level and drawing type and finds the same points.
- **G3 (draft, from Sean's words, D016) A new student can label an area from start to end, guided step by step.** Done when: a student who has never labeled a map finishes a simple road (stage 1 in README.md) without help, and the saved result can be read by another program.
- **G2 A new user can install and use HandTrace from the README and the demo alone.** Done when: the demo runs to its end without changing a tracked file, and every command and picture named in the README exists.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **menu tool**: `fcn_HandTrace_createMenusFromFile`, which adds one menu per category to a map figure.
- **feature list**: `Data/MenuCategories.txt`, the one list of road features the menu tool, the demos and the tests read.
- **labeling tool**: `fcn_HandTrace_labelArea`, the guided interface (layout F4: one row of steps per road).
- **live tools**: `fcn_HandTrace_openTracingMap` (a map with the menus) and `fcn_HandTrace_traceLines` (one set of lines); they wait for clicks. The demos play by themselves.
- **GetUserInputPath**: the library that takes the user's clicks and draws the traces.

## Priorities
*As of: 2027-01-01 03:07*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 A guided interface that works from start to end
*Sean, 2026-12-31 (D016): the layout is the most pressing issue: how to guide the user through the steps without getting lost in details. The design is in Documents/Documentation_HandTrace_guidedLabeling.md.*
- **Status:** Waiting
- **Goal:** G3
- **What:** One simple interface that leads the user from the bounding box to the lane markings of a simple road.
- **Why:** The menus hide the order of work, need repeated clicking, and let a user skip important steps (D016).
- **How:** Layout F4 as a working tool, `fcn_HandTrace_labelArea`, tried on one real place after another (D023, D024). F5 later, as a second view.
- **Then:** The next place in Sean's ordered list of seven (README.md, "The areas"; D017): a simple intersection on or near the test track. Not before the simple road works in Sean's hands. Claude's suggestion: where the test track's entrance road meets the public road; the tool must first split paths where they part. (This answers Q028.)
- **Next by:** Sean
- **Next:** Review Documents/Documentation_HandTrace_wizardFlowchart.md (Q036, Q037); Q035 for the repair of B019.
- **Sean's part:** Heavy: trying the tool on real places
- **Can start:** now
- **Waits on:** Q035, Q036, Q037
- **As of:** 2027-01-02 08:53
- **W-items:**
  - W021 (Claude, waiting): the first version of fcn_HandTrace_labelArea works in a person's hands on the road beside the test track; Resumes when: Q035 is answered (B019)
  - W031 (Claude, waiting): every wizard shows a card (what it fills, each box now and proposed) and one button "Fill in these boxes"; the pavement wizard moves to step 2 and fills "CAN go here" as a simple shape that skips vehicles (D027); Resumes when: Q036 and Q037 are answered
  - W032 (Claude, later): wizards for the ways in and out, the paths and all five lane boxes; a whole road is proposed only when the estimates from width, paint and a nearby road agree (D027)
  - W030 (Claude, later): each kind of fence and pole says how strongly it returns LIDAR, and how bad a crash is, from sources that can be cited (D026)
  - W024 (Claude, ready): wizard: the painted lines are found in the picture, with their kind, and the lanes from them; guessed lines move onto the real paint, for all roads at once (D025); tested on the road beside the test track
  - W028 (Claude, later): broken lines are saved as the real dashes, each with its start and end, not as the standard's pattern (D025; OpenDRIVE: explicit road marks)
  - W027 (Claude, later): wizard: a finished piece of road goes on in each direction, step by step, as the user approves, until a junction or a poor fit (D025)
  - W029 (Claude, later): a small test shows whether poles can be found by their shadows, and their height and kind from the shadow's length, on the 12 poles Sean placed (D025, D027)
  - W025 (Claude, later): a helper fills a row of parking stalls from the first one; after it, stalls found in the picture (Sean: RANSAC or Hough transform, D023)
  - W023 (Claude, later): a small test shows whether VDClass' parking code gives drivable turns into one Reber stall, for a car and a bus shape, without crossing the lot's edge (design file, section 6)
  - W022 (Claude, waiting): the Kit's request REQ__Kit_W115: Sean has said what works poorly in each tool, one tool at a time, and what is to be built. The menus are answered (D016); Resumes when: the new interface is chosen, since it may replace the tools
  - W017 (Claude, waiting): tracing one more line of the same kind takes no menu, and the first takes one click; Resumes when: the layout is chosen
  - W020 (Claude, later): the tool proposes lines from the picture and the standard's sizes, so that the test track and the parking lot can be completed

### #2 The markings are complete and true to the standard
*Demo 1 draws 23 US markings to scale. What is still missing is listed in its explanation file.*
- **Status:** Ready
- **Goal:** G1
- **What:** The missing US markings, matching entries in the feature list, and true pictures in the README.
- **Why:** Sean asked for visual accuracy, and the sizes can later serve as first guesses for finding markings.
- **How:** Read the rest of MUTCD Part 3, then Parts 8 and 9; add to `fcn_HandTrace_standardMarkings`.
- **Then:** Sean looks at the new steps of demo 1.
- **Next by:** Claude
- **Next:** W018, highway arrows and median diagonals first.
- **Sean's part:** Light
- **Can start:** now
- **Waits on:** nothing
- **As of:** 2026-12-30 22:40
- **W-items:**
  - W018 (Claude, ready): the missing US markings are in the list and the demo; the feature list has entries for wide dotted and wide broken lines, edge lines and the four crosswalks
  - W019 (Claude, ready): the README's pictures of lane marks are drawn to scale

### #3 HandTrace has its first release
*Withdrawn on 2026-12-30 (D013): the functions are not usable enough yet. Nothing may be open in this file when it is asked again (L001).*
- **Status:** Waiting
- **Goal:** G2
- **What:** The last checks, then one merge and one release that hold everything known.
- **Why:** `main` still loses traces when loading.
- **How:** CLAUDE.md as W012 lists; a clean install (W016); then the merge and the release by skill merge-and-release.
- **Then:** Sean merges and releases.
- **Next by:** Claude
- **Next:** After card #1, W016.
- **Sean's part:** Light: Q009
- **Can start:** after card #1
- **Waits on:** card #1, and Q009 for CLAUDE.md
- **As of:** 2026-12-30 22:40
- **W-items:**
  - W012 (Claude, waiting): CLAUDE.md matches the code; Resumes when: Q009 is answered, in this repo's own chat
  - W016 (Claude, later): a copy of the repo installs into an empty folder: every library arrives, GPSClass included, a second start without the internet runs, the tests pass and the main demo reaches its menu (D014; PathClassLibrary stays in the list, D015)

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q009**, its open half (the installer half was answered yes, D011): May Claude update CLAUDE.md, so that the project's rules match the repaired code? The proposed lines are in the chat of 2026-12-30. (A) Yes. (B) Not now.
- **Q035**: May Claude put the repair of B019 (an object's kind counts at once) into Functions/fcn_HandTrace_labelArea.m? The tool's window and that file must be closed in MATLAB. (A) Yes, all closed. (B) Not yet.
- **Q036**: The pavement goes on past the outline of the area. What should the pavement wizard do there? (A) Cut it at the outline, and say so. (B) Ask each time whether the outline should grow. (C) Keep all of it.
- **Q037**: May Claude build the wizards in the order of Documents/Documentation_HandTrace_wizardFlowchart.md, "Plan": pavement in step 2 first, then painted lines, then paths and lanes? It replaces Q032. (A) Yes, in that order. (B) The painted lines first. (C) Change the flowchart first.

### Tests to run
*T-step ranges and the design file they are in.*
- (none until B019 is repaired)

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- **B019** (Sean, 2027-01-02 08:47): in "Objects", a pole is chosen in the list and its kind changed to telephone or utility pole, but the list still says "Pole, kind not known". Expected: the list shows the new kind. Cause: the kind is saved only by a press of "Chosen ones: this kind", and nothing says so; Sean's file holds no kind for any of the 12 poles. Repair, tested in a copy (all cases of the tool's test pass): a kind picked in the lists counts at once for the chosen ones, the lists show the kind of what is chosen, and a line above them says whose kind it is; the same in "Paint". Not in the repo yet: Q035. To apply: `editKindNow(true)` in Project_HandTrace\scratch.

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean, 2026-12-30 22:06) "there should be no open items (W items, T items, Q items, cards, etc.) before a release." → proposed layer: skill (merge-and-release)

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **W017, the template check:** it fails on one point since 2026-12-30 (7bc17bd): `Drafts/script_demo_HandTrace_traceWithMenus.m: a demo script belongs directly in DemoScripts/`; in DemoScripts/ it must be in the menu, which Sean does not want yet (D013). It clears when the demo returns to the menu; needed before a release.
- **W012**: out of date in CLAUDE.md: the state paragraph, Commands (demo menu, demos, live tools), Layout (`DemoScripts/`, `Data/MenuCategories.txt`, `DEPRECATED/`, `Functions/DEPRECATED/`; no `Releases/`, no `exampleMenuCallbacks.m` in the root), Single sources (one feature list; `dependencies.json`), units (confirmed: latitude, longitude in degrees, D003), Related repos (no public repo calls HandTrace, W010), and the Gotchas about the demo saving over a tracked file and about the retired tool's test. The update was asked by another session, so it waits for Sean's own yes.
- **W013, libraries installed on 2026-12-30, before any install:** DebugTools_v2026_04_18 (118 files), GetUserInputPath_v2026_06_27 (26), PathClass_v2026_06_01 (373), PlotRoad_v2026_02_23 (89). Every file has its release's date, except `fcn_plotRoad_plotLL.m`: 2026-06-26 16:31. What was changed is inferred, since the released file is not on this computer: lines 283 to 285 set the map's center only when a real point exists. The copy: `Project_HandTrace\backups\2026_12_30_handChanged_PlotRoad_v2026_02_23\`.
- **W013, after the install (about 4:33 PM, hidden, no error):** DebugTools_2026_12_24, GetUserInputPath_v2026_12_26, PathClass_v2026_12_27, PlotRoad_v2026_12_24. GPSClass, which PlotRoad lists, was not installed, and no installedFrom.txt was written. Cause, from reading the code: the demo ran the installer of the DebugTools then in Utilities (v2026_04_18), which does not read the libraries' own lists; the next online run uses the new one. Until then an offline run would stop, since the new installer finds libraries by installedFrom.txt. The tests pass without GPSClass.
- **W013, a slip:** at about 4:42 PM a test of the main demo on a copy in the temp folder called the real installer again, by a mistake in the test script. It stopped at its first library with an error; its output shows no download and no removal, and the repo was not touched. The test script now keeps the libraries outside the copy, so the stand-in installer is used.
- **W016**: GetUserInputPath_v2026_12_26 has its own dependencies.json, which names PathClass, so the reason to keep PathClassLibrary in this repo's list is gone (RepoCensus' receipt, 2026-12-28). The release check of DebugTools warns about it. It stays: Sean expects the coming tools to need Path functions (D015).
- **W013**: the move to v1.10 was done as in migration_change_list_2026-12-27.md.
- **Kept as they are, by choice, for the release notes:** `directedPathTwoWay` entries are drawn like one-way paths, since the drawing library has no two-way type. Two old wishes stay in the main demo's TO-DO: a way to compare maps, and a complete list of lane markings (USA: W018; EU: not started).

## Finished (newest first)
- 2027-01-02 T002e (Sean, 8:47 AM): "The find pavement option seems to work", "the highlight looks good, but then what?"; it was unclear what the wizard fills in. From it: D027, W031, W032 and the flowchart. Objects: B019. Fences and the double yellow line were not mentioned. Q032 is replaced by Q037.
- 2027-01-01 B017: after a second outline, the steps "In, out, where", "Paths" and "Roads" kept their green checks (Sean, 10:46 PM: "When drawing a new area, green checks should not be on unfinished items."). Cause: only a new path marked the step after it. Fix: a new outline, arrow or path marks the steps that depend on it "check again", and each says what to add. Guard: test case 20023.
- 2027-01-01 B018: work was lost. "Roads" took "Done" although the two new paths had no road; the tool then opened Road 1, and the center line drawn there for the new area replaced Road 1's own (10:53 PM; found in Sean's file while repairing B017). Fix: "Done" is refused while a path has no road; a center line drawn elsewhere never replaces a road's; after "Roads", the first road that is not done opens. Guard: test case 20023. Sean's file was repaired with Sean's yes (Q034 A): Road 1's line came back from the double yellow line made from it, and the new line is Road 2. The file as it was: `Project_HandTrace\backups\2027_01_01_labels_beforeRepair\`.
- 2027-01-01 W026: clicks on the pavement find the paved region, its edges and the shoulders (`fcn_HandTrace_findPavement`, `fcn_HandTrace_pavementEdges`). Measured on one road only; the numbers are in the design file. In Sean's hands: T002e.
- 2027-01-01 Objects have kinds, with a field for "Other" (`fcn_HandTrace_objectKinds`, D026). Guard: test case 20021.
- 2027-01-01 T002d: "Dragging works now" (Sean, 10:09 PM). B015 is confirmed with a real mouse. The double yellow line was not mentioned; asked again in T002e.
- 2027-01-01 B015: the map could not be moved by dragging (Sean, T002c, "a major flaw"). The tool used MATLAB's own dragging; why that fails in Sean's window is not known. Fix: the tool moves the map itself, from the press, movement and release that the window reports; the release alone is enough. Guard: test case 20019, in four modes. With a real mouse: T002d. B012's fix was not enough.
- 2027-01-01 B016: the two stripes of a double yellow line came closer together when zooming in (Sean, T002c). Cause: widths, gap and dashes were set in pixels of the screen. Fix: all paint is drawn in its real size. Guard: test case 20020.
- 2027-01-01 Shoulders show as green strips in every step (Q027 A). Guard: test case 20016. Sean, 4:36 AM: "Yes, clear", from the picture in the chat only; to be seen in the tool (T002c).
- 2027-01-01 B014: a filled area ("can go", "cannot go") drawn counterclockwise was, for MATLAB, everything on Earth outside it (found by a test while adding the strips; how it looked in a visible window was not seen). Fix: the points are put in clockwise order for drawing; the saved points stay as drawn. Guard: test case 20016.
- 2027-01-01 T002b (Sean, 4:13 AM): the first real road labeled from start to end. Sean's nine points, in the design file's Change log, are done: lanes in feet, shoulders, changes shown at once, solid thin borders, named paint, "Save and close". Guard: test cases 20015 to 20018.
- 2027-01-01 B012: the map could not be moved while "Move a point" was on (Sean, T002b: "Unable to pan"; Sean confirmed at 4:31 AM that it was on). Fix: dragging moves the map, except on a point. Not testable without a real mouse: in T002c.
- 2027-01-01 B013: "the usual lines" came on top of the earlier ones, if those had been accepted (found while fixing T002b's point about shoulders). Fix: the helper replaces its own lines; corrected ones stay. Guard: test case 20005.
- 2027-01-01 B011: the labeling tool said "Zoom level 20.0, sharp enough" over the older, blurred picture (Sean, 3:40 AM, with a screenshot). Measured hidden: the map changes to the sharp picture at 20 exactly, and 19.96 was shown as 20.0. That Sean's value was just below 20 is likely, not proven. Fix: the number is never rounded up; the buttons go to whole levels; after the wheel stops, a value within 0.1 below a whole level goes up to it, and the level is set again so that the map redraws. Guard: test case 20013. Confirmed by Sean at 4:01 AM: "Picture is sharp at zoom level 20 now".
- 2027-01-01 B009: "Move a point" did nothing in the roads step of the labeling tool (Sean, T002). Cause: the code left that step out, but showed the button. Fix: center lines and junctions can be moved there, and points are always shown. Guard: test case 20011.
- 2027-01-01 B010: in the same step, making or drawing roads seemed to do nothing (Sean, T002). On a copy of Sean's labels the code did make the roads, so the exact cause in Sean's window is not proven. Repaired, as the likely causes: one path per direction gave two roads on top of each other; replies were small and far from the button; a press of the mouse could write back old data over a button's result; clicks on the map's toolbar counted as points. Guard: test cases 20010, 20012, and the test of fcn_HandTrace_roadsFromPaths.
- 2027-01-01 The Think session on the guided interface, held 2026-12-31 to 2027-01-01 (D021, D022; Q022 answered A), and W021's first half: nine mock-up pictures.
- 2026-12-30 T001: Sean ran the demos and the live map (10:06 PM). Done from it the same evening: demo 1 draws 23 US markings to scale from the federal standard, each from above and from the road (`fcn_HandTrace_standardMarkings`, with a test); demo 2 says that both places are only started; demo 3 is off the menu. Tracing is too clunky: W017. Q011 answered (D014, D015): the clean install (W016) comes just before the next release.
- 2026-12-30 GPSClass: Sean's run of the installer picked it up through the new DebugTools; Utilities now holds GPSClass_v2026_12_27.
- 2026-12-30 W013: tested with the newest libraries, installed by the real installer (D012): 155 of 155 parts, as before; DebugTools' release check on a copy, 155 of 155 sections, one warning (W016). The main demo's notes are cut into README.md, "Release notes".
- 2026-12-30 W008: the menu tool's test passes with GetUserInputPath_v2026_12_26. Test case 20002 now gives a box five points, as that release does; the two real sessions with a two-point box still load.
- 2026-12-30 W015: the PlotRoad repo is asked to accept a new map with only NaN points (request sent; HandTrace does not wait for it).
- 2026-12-30 B008: the menu tool gave the map library an empty trace, `[nan nan]`, for every menu entry. Tested on 2026-12-30 with PlotRoad_v2026_12_24: the old tool, as on `main`, stops with "Expected MapCenter to be of size 1x2" in a figure without a map, and works in a figure that has one. Fix: the tool draws its empty traces itself. Guard: test case 20008 (failed before the fix, passes after).
- 2026-12-30 W014: template v1.11: demos with solid lines and units, retired code in `Functions/DEPRECATED/`, the live tools as functions with tests (D010), and every point the template check raised.
- 2026-12-30 B005: "Show on Figure" and "Hide on Figure" switched words at each Edit. B006: after loading, all menus were closed; now those open when saved are open. B007: hiding a top menu left the traces two levels down on the map. Guard: test case 20007 (it failed at B005 before the fix; B006 was seen in earlier runs, B007 was only read in the old code).
- 2026-12-30 W010: no other public repo calls HandTrace or reads its files (RepoCensus' receipt of 2026-12-28; 82 public repos searched; 207 private or unconfirmed copies not searched). The file format is unchanged, and `fcn_HandTrace_createMenusFromFile` takes the same inputs as before.
- 2026-12-27 B004: Edit, Save Data and Load Data used the current figure, so with a second map open a trace was drawn in it. Found by reading, then shown by test case 20004 (failed before the fix, passes after). Fix: the tool finds the map of the figure whose menu was clicked.
- 2026-12-27 `Regions_Paved_Intersection` added to the feature list, now 352 features (D008). Guard: test cases 10003 and 20003. Checked the same hour: no branch on GitHub holds work that `main` lacks, except this session's own.
- 2026-12-27 W011: one feature list, `Data/MenuCategories.txt`, moved out of the test script (374 lines, 23 of them repeated, so 351). The older lists are in `DEPRECATED/Categories/`; compared by the last part of each name, only "Intersection" was missing, and the others were renamed (such as the sign numbers). Guard: test case 20003.
- 2026-12-27 W009: the five trace files that held only one empty row are removed (D006). Single white, single yellow dashed and parking spots are read from their `_OLD` files. `laneMarkings_doubleYellow_position_LTITestTrack_OLD.mat` is also one empty row; it stays, as D006 says.
- 2026-12-27 W007: files from other work are gone or retired (the two zips and the checklist removed, D007).
- 2026-12-27 W002, B001: Load Data brings back every menu level. Cause: only entries directly under a top menu were copied. Fix: fcn_HandTrace_createMenusFromFile.m. Guard: test case 20001 (failed before the fix, passes after). The two saved sessions in `Data/` hold one second-level trace each, so nothing in them was lost.
- 2026-12-27 B002: editing a patch stopped with an error; found by test case 20002. Cause: the library returns several graphics objects for patches, directed paths and one-sided segments, and the tool handled one. Same fix and guard file, case 20002.
- 2026-12-27 W003, B003: `directedPathTwoWay` entries can be edited and loaded; drawn as a directed path, since the library has no two-way type. Guard: case 20002. That it failed before was read, not run: case 20002 stopped at patch first.
- 2026-12-27 W001: the menu tool's test runs hidden to its end.
- 2026-12-27 W005: the demo runs to its end and saves in a new file (since replaced by the template's demo menu, W013).
- 2026-12-27 W004: `fcn_HandTrace_traceEachCategory` and its test retired (D004).
- 2026-12-27 W006: README corrected, layout kept.
- 2026-12-27 CLAUDE.md, this queue and the handoff filled in from the code (skill bc-setup, BC011).
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab).
