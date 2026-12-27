# HandTrace   (project code HTRCE)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-27. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): reviews and merges into main (in branch mode Claude makes its own claude/ branches, KIT-D053; in owner-commits mode the owner makes them), approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: ✍️ HandTrace**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: ✍️ HandTrace·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)", "Edit(/<path>)" and "Bash(*<distinctive part of the name>*)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). Never "//C:/...": with the colon it matches nothing (sandbox test 2026-12-07). The Read rule stops Claude's file tools and cat; only the Bash rule stops Windows type and Get-Content; the rule in the global CLAUDE.md covers everything else (scripts, MATLAB, wildcard names). Delete this section only if the repo has no such files. -->
- (none: Sean Brennan, 2026-12-27)

## Git
- GitHub: ivsg-psu/FeatureExtraction_LaneBoundary_HandTrace
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json. To switch modes, the repo owner runs the kit's update_repo_kit.ps1 -GitMode branch (or owner): it changes this line and the settings together, keeping the repo's own rules. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) No `LargeData/` folder yet.

## Purpose
Lets a person trace lane markings, and other road features (parking spaces, barriers, signs, zones), by hand on a satellite map in MATLAB, quickly (from script_demo_HandTrace.m:16 and the menu list in Functions/script_test_fcn_HandTrace_createMenusFromFile.m:118). The traces are saved as `.mat` files in `Data/`, so they can be loaded and edited again (from Functions/fcn_HandTrace_createMenusFromFile.m:508-716). For whom, and which programs read the saved traces: waiting on Sean (Q001, Q002).

State: in development, "alpha testing" (from README.md:423). The menu tool `fcn_HandTrace_createMenusFromFile` is where the recent commits went; `fcn_HandTrace_traceEachCategory` and the second half of the demo look unfinished, as read (W004, W005).

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the kit's start-up hook, installed on each computer, shows Claude the top of the handoff and the open work at session start).
- Paths on this computer (where this repo is, Claude's work folder `Project_HandTrace`, git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_HandTrace_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
Not run by Claude yet: all from reading. Read the Gotchas first: the demo and the tests wait for mouse clicks, and the demo saves over a tracked file.
- Demo: `script_demo_HandTrace` from the repo root; it also installs the libraries into `Utilities/` (from script_demo_HandTrace.m:65-118). The README's `script_demo_Laps` does not exist here (README.md:134).
- The menu tool alone, after the demo's install and flag sections: the "advanced example" section of `Functions/script_test_fcn_HandTrace_createMenusFromFile.m` (from line 108 there).
- Full test suite: `fcn_DebugTools_testRepoForRelease('_HandTrace_', 999999)`, switched off in the demo by `if 1==0` (from script_demo_HandTrace.m:145-149).
- Rebuild or batch command: none found.

## Layout (only what differs from the profile's standard)
- `Data/Categories_*.txt`: the category lists read by `fcn_HandTrace_traceEachCategory` (from fcn_HandTrace_traceEachCategory.m:668, :787). `Data/BACKUP_Categories/`: an earlier set of the same lists (from file names and contents).
- `Data/LTITestTrack/`, `Data/Reber/`: traces of the test track and of the Reber parking lot (from file names and script_demo_HandTrace.m:174-202).
- `Data/40.79...N_77.86...W_..._20.000.mat` and alike: sessions saved by the menu tool; the name is the map window (south, west, north, east, zoom) (from fcn_HandTrace_createMenusFromFile.m:564-600).
- `Data/AABBs_LocalRegion1.jpg` and alike (menu name, submenu name, number): pictures shown by the menu's "Show Examples" (from fcn_HandTrace_createMenusFromFile.m:300-308).
- `Images/`: one picture per kind of lane marking, used by the README and the demo (from README.md:169-342).
- `Releases/`: two zip files of another library, BreakDataIntoLaps (from file names; W007).
- `exampleMenuCallbacks.m` in the root: a stand-alone example of MATLAB menus; nothing here calls it (from a search).

## Single sources ("one list in one place")
- Categories a user can trace: **two lists today, in different forms**. The menu tool's list is written inside its test script (Functions/script_test_fcn_HandTrace_createMenusFromFile.m:118-518, five parts per line); `fcn_HandTrace_traceEachCategory` reads `Data/Categories_*.txt` (four or five parts per line). Which one stays: Q003.
- Libraries to install: the `dependencyURLs` list (script_demo_HandTrace.m:69-90). `dependencies.json` is written by the RepoCensus repo (from its commit messages) and differs: it has BreakDataIntoLaps and lacks PathClassLibrary.
- Allowed drawing types: `validInputTypes` in the GetUserInputPath library (Utilities/GetUserInputPath_v2026_06_27/Functions/fcn_GetUserInputPath_getUserInputPath.m:346).   <!-- Other files point to the list instead of copying it (example: "what never goes to the student repo: README.md, 'What stays in this repo'"). -->

## Conventions for this repo
- Units and coordinates: UNCONFIRMED (Q002): traced points are rows of [latitude longitude] in decimal degrees, west negative (from the example data in Functions/script_test_fcn_HandTrace_traceEachCategory.m:275 and the plotting lines, now commented out, at fcn_HandTrace_createMenusFromFile.m:281-282).
- The plotting library's ENU origin is the test track base station: 40.86368573, -77.83592832, altitude 344.189 (from script_demo_HandTrace.m:127-133; the altitude's unit is not stated there).
- Menu line format, five parts: `Menu_Submenu_Subsubmenu, color as 1x3, size, required or notRequired, drawing type`; underscores make the menu levels, at most three (from fcn_HandTrace_createMenusFromFile.m:907-926, :982).
- Inside a figure, everything about the menus is kept in the figure's `UserData` as `menuStruct`; its own fields start with `self`, so no category name may contain "self" (from fcn_HandTrace_createMenusFromFile.m:87-104, :335).

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- GetUserInputPath (ivsg-psu/PathPlanning_PathTools_GetUserInputPath): takes the user's clicks and draws the traces (from fcn_HandTrace_createMenusFromFile.m:258, :278, :680).
- PlotRoad (ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad): draws the satellite map (from fcn_HandTrace_createMenusFromFile.m:104).
- DebugTools (ivsg-psu/Errata_Tutorials_DebugTools): installer, path set-up and test runner (from script_demo_HandTrace.m:104-115, :148).
- PathClassLibrary (ivsg-psu/PathPlanning_PathTools_PathClassLibrary): installed by the demo (script_demo_HandTrace.m:73); in this repo's functions it is called only in commented-out code (from fcn_HandTrace_traceEachCategory.m:501).
- BreakDataIntoLaps: called only by the leftover template function (from Functions/fcn_HandTrace_TEMPLATE.m:229); the demo does not install it.
- Repos that use HandTrace or its saved traces: waiting on Sean (Q002).

## Glossary
- Menu tool: `fcn_HandTrace_createMenusFromFile`, which adds a "Data" menu and one menu per category to a map figure.
- AABB: axis-aligned bounding box; here, the area being marked (from script_test_fcn_HandTrace_createMenusFromFile.m:119).
- LTI test track: the Penn State test track traced in `Data/LTITestTrack/` (from script_demo_HandTrace.m:169, :457).
- Reber: a parking lot at Penn State (from script_test_fcn_HandTrace_traceEachCategory.m:53-69).

## Gotchas
All from reading, nothing was run.
- **The demo saves over a tracked file:** script_demo_HandTrace.m:351 writes the new clicks to `Data/parkingSpaces_ReberParkingLot.mat`. More saves of this kind are at :488 (its file list is all commented out) and :629.
- **The installer changes the repo:** it deletes library folders in `Utilities/` that are not the latest release (Installer/fcn_DebugTools_autoInstallRepos.m:361), downloads the newest (:379) and copies itself over the tracked `Installer/` file (:430; expected, commit it).
- **Tests and demo wait for a person:** the demo (:349) and the `traceEachCategory` test (:112) stop until someone clicks, so neither can run in `matlab -batch`.
- The menu tool's test writes `menu_def.txt` in the current folder and deletes it at the end of each section; a section that stops early leaves it behind (script_test_fcn_HandTrace_createMenusFromFile.m:69-76).
- The menu tool's "Save Data" and "Load Data" start in `Data/` under the current folder, so run from the repo root (fcn_HandTrace_createMenusFromFile.m:538, :625).
- The test runner's text-replacement block is switched off (Utilities/DebugTools_v2026_04_18/Functions/fcn_DebugTools_testRepoForRelease.m:477).
- `Documents/HandTraceDocumentation.pptx` is 18.9 MB, close to the 20 MB limit for committed files.
- A search from the repo root skips `Utilities/` (git-ignored): search with that folder as the start.
