# Decisions: HandTrace
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-27 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

*D002 to D005: Sean's answers were given in the Kit's chat (2026-12-27, 4:22 to 4:26 AM) and passed on by the Kit's session at 4:26 AM; they are the Kit's wording, not Sean's own.*

## D002 · 2026-12-27 04:26 ET · Sean Brennan (relayed by the Kit, its Q372)
Both draft goals of this repo stand (G1, G2).  ← Q001
Why: not given.
Affects: work_queue.md, Goals.

## D003 · 2026-12-27 04:26 ET · Sean Brennan (relayed by the Kit, its Q377)
Traced points are latitude, longitude, in degrees. The file format stays as it is until RepoCensus says who reads the files.  ← Q002 (first half)
Why: not given.
Affects: W010, saved trace files, CLAUDE.md (Conventions).

## D004 · 2026-12-27 04:26 ET · Sean Brennan (relayed by the Kit, its Q378)
Retire `fcn_HandTrace_traceEachCategory`: it and its test move to a `DEPRECATED` folder; the category lists serve the menu tool only.  ← Q003
Why: not given.
Affects: W004.

## D005 · 2026-12-27 04:26 ET · the Kit's default, told to Sean (relayed by the Kit)
Look at the sizes of the variables inside the five very small trace files and report; restore nothing yet.  ← Q004
Why: whether they were emptied on purpose is not known.
Affects: W009.

*D006 and D007: Sean's answers in the Kit's chat (2026-12-27, about 4:39 AM), passed on by the Kit's session, in its wording.*

## D006 · 2026-12-27 04:39 ET (about) · Sean Brennan (relayed by the Kit, its Q386)
Remove the five empty trace files; the `_OLD` files stay, under their names.  ← Q005
Why: not given.
Affects: W009, Data/, script_demo_HandTrace.m.

## D007 · 2026-12-27 04:39 ET (about) · Sean Brennan (relayed by the Kit, its Q387)
Remove the two BreakDataIntoLaps zips in `Releases/` and the BreakDataIntoLaps release checklist in `Documents/`.  ← Q006
Why: not given.
Affects: W007.

## D008 · 2026-12-27 04:58 ET (about) · Sean Brennan (relayed by the Kit, its Q391)
Add the region `Regions_Paved_Intersection`, a patch, to the feature list.  ← Q007
Why: not given.
Affects: Data/MenuCategories.txt and the menu tool's test.

## D009 · 2026-12-27 05:00 ET (about) · Sean Brennan (relayed by the Kit, its Q392 and Q393)
The move to the lab's template needs no yes for each change list. The main demo and demo scripts get the template's names and form; names, inputs and results of library functions stay. Code zips and stray system files may be removed after a check; any other removal, and any renamed function, waits for Sean.  ← Q008 (its template part)
Why: not given.
Affects: W013. Claude read it as the template's form for every demo in the menu, so the two live tools stay out of the menu. Not taken from it: the change to CLAUDE.md and the library download, which wait for Sean's own yes (Q009).

## D010 · 2026-12-30 15:25 ET · Claude (Sean may change it)
The two live tools are functions, not demo scripts: `script_demo_HandTrace_traceOnMap` is now `fcn_HandTrace_openTracingMap`, and `script_demo_HandTrace_traceLines` is now `fcn_HandTrace_traceLines`, each with a test. Neither was ever on `main` or released, so no caller breaks.
Why: the template allows only panel demos in `DemoScripts/`, and the main demo's TO-DO of 2026-02-17 asked for the second one as a function.
Affects: W014, README.md, Data/README_DATA.md, T001.

## D011 · 2026-12-30 15:04 ET (about) · Sean Brennan (relayed by the Kit, its Q428)
HandTrace's agent may run the repo's installer once, hidden, after writing down the installed versions and checking that nothing in `Utilities/` was changed by hand; a changed file means stop and tell the Kit.  ← Q009 (the installer half)
Why: not given.
Affects: W013. One changed file was found, so the installer has not run (Q010).

## D012 · 2026-12-30 15:43 ET (about) · Sean Brennan (relayed by the Kit, its Q429)
The installer may run once although it deletes the hand-changed `fcn_plotRoad_plotLL.m`; the kept copy stays, and the PlotRoad repo is told by a request.  ← Q010
Why: not given.
Affects: W013, W015. Done the same day, about 4:33 PM.

## D013 · 2026-12-30 22:06 ET · Sean Brennan (in this repo's own chat)
No release yet: "Functions as they exist now are not usable enough to release yet. Much more refinement is needed". Before a release, "there should be no open items (W items, T items, Q items, cards, etc.)". Demo 1: the examples visually correct, from the federal standards, bird's-eye and perspective side by side. Demo 2 must not imply that its two areas are complete. Demo 3: "let's pull this demo item off the main menu until the build-out is more complete." `fcn_HandTrace_openTracingMap`: "too clunky and not automated enough to use quickly".  ← T001
Why: Sean tried the demos and the live map.
Affects: T001 closed, the release request of 16:55 withdrawn, W017 to W020, L001.

*D014 and D015: Sean's answers in the Kit's chat, given between 4:56 PM and 10:42 PM on 2026-12-30, passed on by the Kit's session.*

## D014 · 2026-12-30 (time not known) · Sean Brennan (relayed by the Kit, its Q430)
A clean installation may be tried in a copy of HandTrace in a new empty folder in `Project_HandTrace\scratch`, hidden, at most three runs; it may download the listed ivsg-psu libraries, nothing else.  ← Q011
Why: not given.
Affects: W016. Not run yet: it was asked for the release that D013 withdrew, and the code will change before the next one.

## D015 · 2026-12-30 (time not known) · Sean Brennan (relayed by the Kit, its Q431)
PathClassLibrary stays in `dependencies.json`: "many of the tools that need to be developed immediately within the library are likely going to need Path functions. [...] Let's get to where the functions are working and then refine the dependencies."  ← Q011
Why: as quoted.
Affects: W016. The release check's warning about it is accepted.
