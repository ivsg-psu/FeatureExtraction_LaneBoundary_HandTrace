# Work queue: HandTrace   (updated 2026-12-27)
Next IDs: Q005 · S001 · W010 · D002 · T001 · B001 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 (draft) A person can trace every road feature on the menu, save the traces, and get all of them back when loading.** Done when: a test saves and loads one entry of every menu level and drawing type and finds the same points.
- **G2 (draft) A new user can install and use HandTrace from the README and the demo alone.** Done when: the demo runs to its end without changing a tracked file, and every command and picture named in the README exists.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **menu tool**: `fcn_HandTrace_createMenusFromFile`, which adds one menu per category to a map figure; the newest work in this repo.
- **category tool**: `fcn_HandTrace_traceEachCategory`, an earlier way to do the same through the figure's legend.
- **GetUserInputPath**: the library that takes the user's clicks and draws the traces.

## Priorities
*As of: 2026-12-27 04:16*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 The menu tool draws, saves and reloads every kind of entry, and a test proves it
*The menu tool is the live part of this repo. Read from the code, three faults stand out: its test stops at the first case, loading brings back only second-level entries, and one drawing type is refused by the library. None has been run yet.*
- **Status:** Now
- **Goal:** G1
- **What:** Settle the three suspected faults with small tests, fix those that are real, and check the coming change in the GetUserInputPath library.
- **Why:** Traces are hours of hand work; a load that leaves some out, followed by a save, would lose them.
- **How:** One small hidden test per fault first; a fault that shows becomes a bug item, then a fix.
- **Then:** Sean tries the tool on a real map.
- **Next by:** Claude
- **Next:** Write the small test of W002 (save and load of a third-level entry).
- **Sean's part:** Light: tries the repaired tool once
- **Duration:** Claude 60 min, Sean 10 min
- **Can start:** now
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W002 (Claude, now): loading a saved session brings back every trace; next: the small test in Item notes
  - W003 (Claude, now): entries of type `directedPathTwoWay` can be edited; next: the small test in Item notes
  - W001 (Claude, now): the menu tool's test runs to its end and checks results; next: give its first case five-part lines
  - W008 (Claude, now): the request from GetUserInputPath (its W001) is answered; next: write the receipt

### #2 One way to list and trace categories, not two
*The category tool stops at once, as read, because its new file-reading code is half written. The menu tool does the same job in another way and has its own list. Sean decides which stays.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Keep one tool and one category list, in one form.
- **Why:** Two lists drift apart, and the older tool cannot be used as it is.
- **How:** After Sean's answer, either retire the category tool or finish it; the list moves to one file.
- **Then:** Claude removes or updates the test of the tool that goes.
- **Next by:** Sean
- **Next:** Answer Q003 (which tool stays).
- **Sean's part:** Light: one answer
- **Duration:** Claude 45 min, Sean 2 min
- **Can start:** when Q003 is answered
- **Waits on:** Sean's answer to Q003
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W004 (Claude, waiting): the category tool is retired or repaired; Resumes when: Q003 is answered

### #3 The demo, the README and the files describe this repo, not the one it was copied from
*The repo began as a copy of BreakDataIntoLaps, and much of that is still here. The demo also saves over a tracked data file and, as read, stops halfway.*
- **Status:** Now
- **Goal:** G2
- **What:** A demo that runs to its end and leaves tracked files alone; a README about hand tracing; leftovers gone; data files that hold what their names say.
- **Why:** A new user following the README today is sent to a script that does not exist.
- **How:** Demo first, then README, then the leftovers, each shown to Sean before anything is removed.
- **Then:** Sean reads the README once.
- **Next by:** Claude
- **Next:** Draft the new order of the demo (W005) and show it to Sean before editing.
- **Sean's part:** Light: approves the demo order and the removals
- **Duration:** Claude 90 min, Sean 15 min
- **Can start:** now
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W005 (Claude, now): the demo runs to its end and saves over nothing tracked; next: draft the new order
  - W009 (Claude, waiting): the very small trace files are known to be right or are restored; Resumes when: Q004 is answered
  - W006 (Claude, now): the README describes HandTrace; next: list the wrong lines for Sean
  - W007 (Claude, now): files left from other work are gone; next: list them for Sean

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to. These four are asked by the Kit's session, not here.*
- **Q001**: Are these the right goals for the HandTrace repo: G1, a person can trace every road feature on the menu, save the traces, and get all of them back when loading; G2, a new user can install and use HandTrace from the README and the demo alone? (A) Yes, both: the "(draft)" marks come off. (B) Only G1: the demo and README card goes to Someday. (C) Other goals: Sean names them.
- **Q002**: Which programs or repos read the trace files that HandTrace saves in `Data/`, and are the saved points [latitude longitude] in decimal degrees? The code suggests that order but does not state it, and another library asks whether any reader expects a bounding box as exactly two points. (A) No program reads them yet, and the order is right: Claude records both. (B) The order is right, and Sean names the readers: Claude lists them in `CLAUDE.md`. (C) The order or unit is different: Sean says which.
- **Q003**: HandTrace has two tools for tracing by category. `fcn_HandTrace_createMenusFromFile` (menus at the top of the map figure) got all the recent work; `fcn_HandTrace_traceEachCategory` (clicks in the legend) stops with an error as read. What should become of the second? (A) Retire it: Claude moves it and its test to a `DEPRECATED` folder, and the `Data/Categories_*.txt` lists become the menu tool's one list. (B) Finish it: both stay. (C) Leave it for now, with a note in its header that it is unfinished.
- **Q004**: Five trace files are only 191 to 208 bytes, about the size of an empty variable: `parkingSpaces_ReberParkingLot.mat` in `Data/` (the copy in `Data/Reber/` has 2741 bytes), and in `Data/LTITestTrack/` the files for double yellow, single white, single yellow dashed and parking spots (three of them have a larger `_OLD` twin). Were they emptied on purpose, to be traced again? (A) Not sure: Claude reads the sizes of the variables inside and reports before anything changes. (B) Yes, on purpose: nothing to do. (C) No: Claude proposes which `_OLD` file to restore for each.

### Tests to run
*T-step ranges and the design file they are in.*
- (none)

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- (none confirmed: W001 to W005 are suspected from reading; each becomes a B-item once a test shows it)

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- (none)

## Item notes
*Longer records of cards, by ID, when a card would grow too long. All from reading on 2026-12-27; nothing was run.*
- **W001**: the first case (Functions/script_test_fcn_HandTrace_createMenusFromFile.m:60-73) gives lines with no commas, but the tool now needs five comma-separated parts and stops with an error (Functions/fcn_HandTrace_createMenusFromFile.m:908-911), so the later cases never run. It also uses a plain figure, not a map. The whole script holds no active check of a result. Test: run the first case alone.
- **W002**: "Load Data" copies saved points back only for entries directly under a top menu (fcn_HandTrace_createMenusFromFile.m:670-695). Entries one level deeper (such as `Stripes_Painted_WhiteSingleSolid`) and top menus without submenus are rebuilt with no points. The file itself is not changed, but saving over it afterwards would lose them. Test: a three-line menu, points put in at the third level, save, load, compare.
- **W003**: the menu list uses `directedPathTwoWay` (script_test_fcn_HandTrace_createMenusFromFile.m:145-149), but the installed GetUserInputPath v2026_06_27 accepts only path, points, patch, aabb, directedpath and onesidedsegment (its fcn_GetUserInputPath_getUserInputPath.m:346-348, fcn_GetUserInputPath_updateDrawing.m:184). So "Edit" on such an entry should stop with an error, and "Load Data" too, after it has already cleared the figure (fcn_HandTrace_createMenusFromFile.m:643-655, :680). Test: call updateDrawing with that type. A newer release of the library may already accept it.
- **W004**: the tool calls a new helper on every run (Functions/fcn_HandTrace_traceEachCategory.m:173), which uses two variables that are never set, `sorted` and `arbitrary` (:686), and later fills a struct as if it were a cell array (:776). The older helper wants exactly four parts per line (:821, :835), while six of the `Data/Categories_*.txt` files have five and `Categories_aaaPreferredOrder.txt` has one. It also returns the input categories, not the user's edits (:212). Its test loads a saved file through a variable that is never set (script_test_fcn_HandTrace_traceEachCategory.m:81; not reached, as the file does not exist). Test: call the tool with no inputs on a hidden figure.
- **W005**: script_demo_HandTrace.m:360 uses variables that are never set (`saveFileName` and others), so the demo should stop there; :429 is an example that raises an error on purpose; :351 and :629 save over the loaded file. The switched-off test-track section names a file in `Data/` that is in `Data/LTITestTrack/` (:201, also :457-465). Test: `checkcode` on the demo, then a run with the click function replaced.
- **W006**: README.md: the purpose ends in "(I think)" (:25); "About The Project" and the function list describe breaking data into laps (:105-114, :356); the script named is `script_demo_Laps` (:134, :401); the picture `fcn_Laps_plotLapsXY.png` is not in `Images/` (:359); GetUserInputPath and PlotRoad are missing from the libraries (:157-161); the menu tool and the category tool are not mentioned; the links go to other repos (:30-32, :434). `Data/README_DATA.md` is still the empty template.
- **W007**: `Functions/fcn_HandTrace_TEMPLATE.m` and its test are the laps function under a new name, and as read cannot run (:223 uses `flag_start_is_a_point_type`, never set); `Releases/` holds two BreakDataIntoLaps zips (13.6 MB together); `Documents/~$HandTraceDocumentation.pptx` is a PowerPoint lock file, tracked although now ignored; the release checklist in `Documents/` is named for BreakDataIntoLaps; `exampleMenuCallbacks.m` is a stand-alone example.
- **W008**: request REQ_GetUserInputPath_W001: in its next release, a bounding box will come back as five points instead of two. As read, no HandTrace code counts the rows of a box: the points are stored and passed on (fcn_HandTrace_createMenusFromFile.m:242-291, :680-686). Programs outside this repo: Q002. The run of the menu tool's test it asks for needs W001 first.
- **W009**: sizes from `git ls-tree` on 2026-12-27; the files were not opened. Data/parkingSpaces_ReberParkingLot.mat 192 bytes; in Data/LTITestTrack: laneMarkings_doubleYellow 204, laneMarkings_singleWhite 200 (its _OLD 2762), laneMarkings_singleYellowDashed 208 (_OLD 495), parkingSpots 191 (_OLD 825); laneMarkings_doubleYellow_position_LTITestTrack_OLD is 213, but its current twin has 4111.

## Finished (newest first)
- 2026-12-27 CLAUDE.md, this queue and the handoff filled in from the code (skill bc-setup, BC011).
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab).
